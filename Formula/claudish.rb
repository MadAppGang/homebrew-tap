class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.2/claudish-darwin-arm64"
    sha256 "d0075edf10ee9a23d000d5efc590832972d7a780862a7361977989631bd95e3d"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.2/claudish-darwin-x64"
    sha256 "4a1ec52216a40affc2ab4103179275d845e234e71e92b573e30f52eda269f985"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
