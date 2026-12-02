class TmuxMcp < Formula
  desc "MCP server for agent-oriented tmux control with native process detection"
  homepage "https://github.com/MadAppGang/tmux-mcp"
  version "2.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.0/tmux-mcp_darwin_arm64.tar.gz"
      sha256 "597675a65370fd2cf9f75c5d59dd47ad42c1a0cf0c16050b11bffa2053e21897"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.0/tmux-mcp_darwin_amd64.tar.gz"
      sha256 "b6648e6456eba59e4fadc383cb72049c4c0fda1b9874d6a4c5c5014fe8a96922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.0/tmux-mcp_linux_arm64.tar.gz"
      sha256 "1674a59bf79e3e81c9968dd62edd97b5698f7359f0c378e58634994df68e54c9"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.0/tmux-mcp_linux_amd64.tar.gz"
      sha256 "bd3e5084e8ef34f36baa81f1028882d098bac959caf61a69e40347d29516a5ce"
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
