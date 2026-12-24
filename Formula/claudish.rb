class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.7"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.7/claudish-darwin-arm64"
    sha256 "9999702f4b0467be517fa3c8bcddb41260ddf1cbfa1990a6033cfa9d4104b644"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.7/claudish-darwin-x64"
    sha256 "a12d2c77665bccd17ab0243b6db12a997d6a96a075c97bb2f3ec150c9e73f177"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
