class TmuxMcp < Formula
  desc "MCP server for agent-oriented tmux control with native process detection"
  homepage "https://github.com/MadAppGang/tmux-mcp"
  version "2.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.2/tmux-mcp_darwin_arm64.tar.gz"
      sha256 "a2ae2c747aa0e0cbfc39830ff454e3302cd3ed18144b5d1e9437f6af03fd7cb3"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.2/tmux-mcp_darwin_amd64.tar.gz"
      sha256 "ca688bd0480ef034178214ce1d8448f2a355729e98a3b275629df3aa77d89793"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.2/tmux-mcp_linux_arm64.tar.gz"
      sha256 "b90ef256a8767300fa2d13d2244fa5ad82fb8c446479aaa2b40517ef52759037"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.2/tmux-mcp_linux_amd64.tar.gz"
      sha256 "0d469ec3d3b38b4467f9fefd7a1901199c84934c82f74baee509451a7b7d0d37"
    end
  end

  depends_on "tmux"

  def install
    bin.install "tmux-mcp"
  end

  test do
    assert_match "tmux-mcp", shell_output("#{bin}/tmux-mcp --help 2>&1", 2)
  end
end
