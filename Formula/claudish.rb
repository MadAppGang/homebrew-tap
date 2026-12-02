class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.1/claudish-darwin-arm64"
    sha256 "639589ece8ab141dcbe1acadf5200fa2fe7b47288e5d721b517e6ddf0904af15"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.1/claudish-darwin-x64"
    sha256 "3b9e6b031aebb8926b6c769dd7cec13704942e6d9f84b0b308919b2298210d7c"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
