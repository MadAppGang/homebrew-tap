class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.5"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.5/claudish-darwin-arm64"
    sha256 "0c37e52d35a1e93d4c508cbf06a7ea74002c886edfca72fa1a2d7e54cc04c43c"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.5/claudish-darwin-x64"
    sha256 "a3574fb24277333c4e611696a83792926941468e3c9828d61622ea6cdcef9ca9"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
