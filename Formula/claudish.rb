class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.3"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.3/claudish-darwin-arm64"
    sha256 "36b091500bdbba0c152ce136d373abd42ccf2930fb0bbb5d212d6b5da1235f1a"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.3/claudish-darwin-x64"
    sha256 "fa1f77017c36ee7b6b1d6eb9e398455493edd735c8dc21670a560efa3edd29f3"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
