class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.2/claudish-darwin-arm64"
    sha256 "72c730b68a70fe73a7ca50dc3c6eff94bdbeecaf7ba80f8bb42c5710fcc146fe"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.2/claudish-darwin-x64"
    sha256 "c6b21ef422b45cbf9d6e9054adff9a67d209cf7b8fb9826c9df5b87a284ba85e"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
