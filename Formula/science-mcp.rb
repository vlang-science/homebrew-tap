class ScienceMcp < Formula
  desc "Bounded scientific computing Model Context Protocol server written in V"
  homepage "https://vlang-science.github.io/science-mcp/"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vlang-science/science-mcp/releases/download/v0.2.0/science-mcp-v0.2.0-macos-arm64.tar.gz"
      sha256 "f0c8e29e9f7050353ad8829028d4f722c6e129994fdff80e5a7b432b483134cd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/science-mcp/releases/download/v0.2.0/science-mcp-v0.2.0-linux-x86_64.tar.gz"
      sha256 "3899b79a5e3290824cba35e65df93c91170021fd49ea17a6d066b85d45deef25"
    end
  end

  def install
    bin.install "science-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/science-mcp --version")
    assert_match '"count"', shell_output("#{bin}/science-mcp --list-tools")
    assert_match '"ui_views"', shell_output("#{bin}/science-mcp --list-ui")
    assert_match "vlang-science", shell_output("#{bin}/science-mcp --server-card")
  end
end
