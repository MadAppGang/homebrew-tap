class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.0/claudish-darwin-arm64"
    sha256 "5f23bbc7aa2be2a497a72053942961f8c4fae3c99d8b22fe4af0d9c0b9c64bed"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.0/claudish-darwin-x64"
    sha256 "71900a98be7301a19fb8dc9a3319bae1a872e750d6b01374b4be38f6607894a4"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
