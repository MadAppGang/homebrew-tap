class TmuxMcp < Formula
  desc "MCP server for agent-oriented tmux control with native process detection"
  homepage "https://github.com/MadAppGang/tmux-mcp"
  version "2.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.3.0/tmux-mcp_darwin_arm64.tar.gz"
      sha256 "2a3550632526b9dff6d540625f7b6885523d0390b976479f8f2c94515ef6e521"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.3.0/tmux-mcp_darwin_amd64.tar.gz"
      sha256 "63599f5ea847c06176ea13fe53418e2adf06fe6ca03cdae1abd313767e480f5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.3.0/tmux-mcp_linux_arm64.tar.gz"
      sha256 "bbdfffed8d82c903aadc23460b5971ad3efbf63c3289fdf60ad9de60c78593f3"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.3.0/tmux-mcp_linux_amd64.tar.gz"
      sha256 "6fe9134a554c8d0e500a4bba1854c55ce8707617fb0abfdc9e881a564cced4c9"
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
