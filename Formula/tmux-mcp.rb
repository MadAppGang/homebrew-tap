class TmuxMcp < Formula
  desc "MCP server for agent-oriented tmux control with native process detection"
  homepage "https://github.com/MadAppGang/tmux-mcp"
  version "2.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.1/tmux-mcp_darwin_arm64.tar.gz"
      sha256 "a49de34bef107193d6901813f520b3a4e3c19f64802c37a0ac35e8b1c054feaa"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.1/tmux-mcp_darwin_amd64.tar.gz"
      sha256 "b9e736e96a3ec0112ab148de8c6102ce4de0821289a784429c91e79812da8864"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.1/tmux-mcp_linux_arm64.tar.gz"
      sha256 "e610955d24ccda22a8224ba0bf92f3208aa013738ac4d5f04d4fb7549238fc73"
    end
    on_intel do
      url "https://github.com/MadAppGang/tmux-mcp/releases/download/v2.4.1/tmux-mcp_linux_amd64.tar.gz"
      sha256 "9b03b07fbe8c694c65fdc82410dee5913983ba46fa3da25550f049b502c779b1"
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
