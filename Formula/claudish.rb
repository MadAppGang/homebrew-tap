class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.1/claudish-darwin-arm64"
    sha256 "c09041e9a31df6c7263860bfa7074da73c43dfe8f24a7835113a309864b31bb0"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.1/claudish-darwin-x64"
    sha256 "cbbac9674258008b228eb305b9e28cfe8a9171fec6b8f763c7c105fa22cee2a7"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
