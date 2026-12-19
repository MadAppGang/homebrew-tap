class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.4.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.0/claudish-darwin-arm64"
    sha256 "daf5cdb06e67b175ba9ca9b58b04dba8643f324845079e676ec22cc78cc14290"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.4.0/claudish-darwin-x64"
    sha256 "95514765396edce514bca3f9929e2131e52bdc974b23440da757a37635469975"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
