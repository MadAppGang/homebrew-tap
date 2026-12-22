class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.3"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.3/claudish-darwin-arm64"
    sha256 "a247d24d088bfdf5b2f780a726a360502cd79e92b6b619ce1633c7762581cfd2"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.3/claudish-darwin-x64"
    sha256 "61bbd99064e935c4fe816422fb1da85ba12f86b7262621f50e9209ce1ba502fe"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
