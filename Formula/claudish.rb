class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.6.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.2/claudish-darwin-arm64"
    sha256 "c8153ef2ac132ddc4f9a7f7784ad2471cbb6f4a7f617258a0c870f9d4031d5a6"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.2/claudish-darwin-x64"
    sha256 "24d15f394b2df2d50510e23cfc519e42a2166ddfad6351bc660f83d7ebda66a9"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
