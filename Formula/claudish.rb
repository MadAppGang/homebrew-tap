class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.31.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.31.1/claudish-darwin-arm64"
    sha256 "ebca31b80da41c43ca3abeab1248f2ce6d93f9722bbae613774f1d92ef9f23a0"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.31.1/claudish-darwin-x64"
    sha256 "134677ebb0328661af41a6d4790851c15729e20f6873bbccbe27823c1d8adfa9"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
