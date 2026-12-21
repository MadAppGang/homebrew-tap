class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.1/claudish-darwin-arm64"
    sha256 "aebc77bb6435f3d97c48a2ef3b8e936414c4a9c5eec6402e4c8c07692653376c"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.1/claudish-darwin-x64"
    sha256 "2b9e627a6a1edd15ec54e093b4cdf3336c4bb446b31ee333b6d6d1f2ebbf1cc3"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
