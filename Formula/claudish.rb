class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.4"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.4/claudish-darwin-arm64"
    sha256 "312c216696ab582d209d64018c1db7e3a1f33e3592854974ef4a4cf76103c6f8"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.4/claudish-darwin-x64"
    sha256 "ba5cdb00fab1c253cb92883165e69bd113ac7fbac80eaeb40dc71113067bff09"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
