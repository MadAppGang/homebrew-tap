class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.1.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.0/claudish-darwin-arm64"
    sha256 "09d2af9388ea953c4b120fe6ea9fdfb46e396aa3189904a0dc82ffa908bfd9e9"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.0/claudish-darwin-x64"
    sha256 "cf125ecd684705c2d30cd3d950495f2eeee14166a0d65991a501b113d47c7d53"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
