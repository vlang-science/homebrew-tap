class ScienceMcp < Formula
  desc "Bounded scientific computing Model Context Protocol server written in V"
  homepage "https://vlang-science.github.io/science-mcp/"
  version "0.1.0"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/vlang-science/science-mcp/releases/download/v0.1.0/science-mcp-linux-x86_64"
      sha256 "5072ee61778721bac7d0944249b3c55c203dbd7a5d966066d5f753a2cd9a890b"
    end
  end

  depends_on :linux

  def install
    bin.install "science-mcp-linux-x86_64" => "science-mcp"
  end

  test do
    assert_match "Science MCP", shell_output("#{bin}/science-mcp --help")
  end
end
