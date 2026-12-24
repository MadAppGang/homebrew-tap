class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.6"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.6/claudish-darwin-arm64"
    sha256 "59ecfae24cb356c104362e78e7ccc9a7b3923aa28ab2107998fba7b6e225a76c"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.6/claudish-darwin-x64"
    sha256 "cf9136024b9cf349d167619455fd3d0dd6cfde9c5c611d6281c0430a353078b9"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
