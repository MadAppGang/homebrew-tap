class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.2.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.2.0/claudish-darwin-arm64"
    sha256 "b8b624fd0450ab708698d481db9e5f27d4ffcc878a160161d7201b430dcc6434"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.2.0/claudish-darwin-x64"
    sha256 "78b04224a232cd532072d321d714765b327551a8d6693c0ed1db519009115ea5"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
