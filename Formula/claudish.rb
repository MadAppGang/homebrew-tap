class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.3.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.1/claudish-darwin-arm64"
    sha256 "79c2dfcbb07c56b97d0d2d3f166f4733cb632e09b8b7e15fd1dac5845a5b356f"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.1/claudish-darwin-x64"
    sha256 "8b150d9f62cafecadb937258a2dee1e7351147b4470fac84e3f43eb4b537dba2"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
