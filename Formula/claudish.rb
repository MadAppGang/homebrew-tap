class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.6.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.0/claudish-darwin-arm64"
    sha256 "dce9ba9806f39ecbdce480eebde34de102ebbe479df45846cbb0f6c7ab35d48e"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.0/claudish-darwin-x64"
    sha256 "2b10710a58183fc1a543c6e38d5ee6730adf791c565f39883c888e4f5a3864a0"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
