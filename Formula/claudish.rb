class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.31.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.31.0/claudish-darwin-arm64"
    sha256 "3414b621d2ce3587f8838306345aa4872355ca96432cfbf9b038a4e663aaea74"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.31.0/claudish-darwin-x64"
    sha256 "4fd3f7e485041a84d0982c6deac12bb6a56d82b3c280341855ad0ead8de3920c"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
