class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.0/claudish-darwin-arm64"
    sha256 "35a61692289d307a69bc657eb326036ab331a4b2061b5a821b7c9b434c683fc6"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.0/claudish-darwin-x64"
    sha256 "ae4aa1f7fec9c06c508521eb6395833288d6ec4dd54f659f3427369923792dab"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
