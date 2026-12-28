#!/usr/bin/env bash
# Download and verify Vlang Science release assets against SHA256SUMS, GitHub
# release asset digests, and optional GitHub build provenance attestations.
#
# Usage: scripts/verify-release.sh <owner/repo> <tag> <asset>...
# Outputs `<sha256>  <asset>` lines to stdout (one per asset).
set -euo pipefail

if [[ $# -lt 3 ]]; then
  echo "usage: $0 <owner/repo> <tag> <asset>..." >&2
  exit 2
fi

repo="$1"
tag="$2"
shift 2

if ! [[ "$repo" =~ ^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]]; then
  echo "invalid repository: $repo" >&2
  exit 2
fi

require_attestation="${REQUIRE_ATTESTATION:-0}"
for tool in gh jq sha256sum; do
  command -v "$tool" >/dev/null || { echo "missing required tool: $tool" >&2; exit 2; }
done

workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT

release_json="$(gh release view "$tag" -R "$repo" --json assets)"
has_sha256sums="$(jq -r '.assets | any(.name == "SHA256SUMS")' <<< "$release_json")"

patterns=()
if [[ "$has_sha256sums" == "true" ]]; then
  patterns+=(-p SHA256SUMS)
fi
for asset in "$@"; do
  [[ "$asset" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "invalid asset name: $asset" >&2; exit 2; }
  patterns+=(-p "$asset")
done

gh release download "$tag" -R "$repo" -D "$workdir" --clobber "${patterns[@]}" >&2

for asset in "$@"; do
  [[ -f "$workdir/$asset" ]] || { echo "asset not found in release $repo@$tag: $asset" >&2; exit 1; }
  actual_sha="$(sha256sum "$workdir/$asset" | awk '{print $1}')"

  if [[ "$has_sha256sums" == "true" ]]; then
    awk -v a="$asset" 'NF == 2 && $1 ~ /^[0-9a-f]{64}$/ && $2 == a { print }' "$workdir/SHA256SUMS" > "$workdir/$asset.sum"
    if [[ "$(wc -l < "$workdir/$asset.sum")" -eq 1 ]]; then
      (cd "$workdir" && sha256sum -c "$asset.sum" >&2)
    else
      echo "asset $asset missing from SHA256SUMS in $repo@$tag" >&2
      exit 1
    fi
  fi

  api_digest="$(jq -r --arg name "$asset" '.assets[] | select(.name == $name) | .digest // ""' <<< "$release_json")"
  if [[ "$api_digest" == sha256:* ]]; then
    expected_sha="${api_digest#sha256:}"
    if [[ "$actual_sha" != "$expected_sha" ]]; then
      echo "SHA-256 mismatch for $asset: downloaded $actual_sha != GitHub asset digest $expected_sha" >&2
      exit 1
    fi
  fi

  if [[ "$require_attestation" == "1" ]]; then
    gh attestation verify "$workdir/$asset" --repo "$repo" >&2
  fi

  printf '%s  %s\n' "$actual_sha" "$asset"
done
