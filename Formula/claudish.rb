class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.5.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.5.0/claudish-darwin-arm64"
    sha256 "347edaef51ec1b2e2ff397fdc118c9f2fa839c5bd012b6f9f492221f5a3302be"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.5.0/claudish-darwin-x64"
    sha256 "1e6d6a67bad41f201332c7c093bd85bef461ad4fc1c1e73c774f13ec93feeec3"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
