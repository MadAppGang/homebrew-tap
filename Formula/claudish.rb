class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.4"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.4/claudish-darwin-arm64"
    sha256 "f558b3dda65f5954bf25341652ce9d2f0e82f26082b13a12be7c88ac4390a9cf"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.4/claudish-darwin-x64"
    sha256 "5c5b668ac673d6bcff1b0c9ddf58052392c7513bdb416ed9537fd0386464fa31"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
