# Vlang Science Homebrew Tap

[![CI](https://github.com/vlang-science/homebrew-tap/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/vlang-science/homebrew-tap/actions/workflows/ci.yml)
[![Studio Release](https://img.shields.io/github/v/release/vlang-science/studio?style=flat&color=6546EF&label=studio)](https://github.com/vlang-science/studio/releases/latest)
[![llama.v Release](https://img.shields.io/github/v/release/vlang-science/llama.v?style=flat&color=6546EF&label=llama.v)](https://github.com/vlang-science/llama.v/releases/latest)
[![Science MCP Release](https://img.shields.io/github/v/release/vlang-science/science-mcp?style=flat&color=6546EF&label=science-mcp)](https://github.com/vlang-science/science-mcp/releases/latest)

Official Homebrew tap for [Vlang Science](https://vlang-science.github.io/) applications.

| Package | Type | Platforms | Command |
|---|---|---|---|
| `vlang-science-studio` | Formula (Linux) / Cask (macOS) | macOS (`arm64`), Linux (`x86_64`) | `brew install vlang-science/tap/vlang-science-studio` |
| `llama-v` | Formula | macOS (`arm64` Metal/CPU), Linux (`x86_64` CPU) | `brew install vlang-science/tap/llama-v` |
| `science-mcp` | Formula | Linux (`x86_64`), macOS (`arm64` starting in `v0.2.0`) | `brew install vlang-science/tap/science-mcp` |

## Install

Add the tap once:

```bash
brew tap vlang-science/tap
```

Install applications:

```bash
# Vlang Science Studio (macOS Apple Silicon app bundle via Cask)
brew install --cask vlang-science/tap/vlang-science-studio

# Vlang Science Studio (Linux x86_64 desktop binary via Formula)
brew install vlang-science/tap/vlang-science-studio

# llama.v (GGUF LLM inference CLI)
brew install vlang-science/tap/llama-v

# Science MCP (bounded scientific Model Context Protocol server)
brew install vlang-science/tap/science-mcp
```

## Upgrade

```bash
brew update
brew upgrade vlang-science/tap/llama-v vlang-science/tap/science-mcp
```

For Vlang Science Studio on macOS:

```bash
brew upgrade --cask vlang-science/tap/vlang-science-studio
```

## Release Verification and Automated Updates

[`.github/workflows/update-formula.yml`](.github/workflows/update-formula.yml)
runs on `repository_dispatch` (`new-release`), manual `workflow_dispatch`, or a
daily schedule. Every formula and cask checksum is verified against upstream
`SHA256SUMS` and GitHub release asset digests via `scripts/verify-release.sh`
before opening an update pull request.
