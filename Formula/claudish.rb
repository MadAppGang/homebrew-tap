class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.6"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.6/claudish-darwin-arm64"
    sha256 "367d45a5ac3ac542a6c2a2f97a642b56c76fe0b7f21d922afc1102cc7e9de135"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.6/claudish-darwin-x64"
    sha256 "f82a5a2e0033e1bd4bae098a70fbaadb4ff237b458fbcf737e8ec075fecd938e"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
