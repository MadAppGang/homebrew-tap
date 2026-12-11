class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.1.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.1/claudish-darwin-arm64"
    sha256 "5341b68f2a6989d3e565aff351f6706b39dfa953fd067a3d62bfd2a66105507b"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.1/claudish-darwin-x64"
    sha256 "a300436541af360a5fc5290f26614387d513019802f3dbc589bbd46152290b19"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
