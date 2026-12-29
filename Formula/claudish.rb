class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.3"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.3/claudish-darwin-arm64"
    sha256 "f0f9397a51d9a2bfe12c934a9bb1d77b2ab5ab6f986ab38c0488a8be27aad644"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.3/claudish-darwin-x64"
    sha256 "90e9330cf004f2ec9d677da400af059c5c6761d79960c3a915eee1e703a57b7c"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
