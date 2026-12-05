class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.5"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.5/claudish-darwin-arm64"
    sha256 "be9b5a2186bf8b1266682ffba149f706b423895ef7e8f79be4393ebfc5bba5e8"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.5/claudish-darwin-x64"
    sha256 "b1ada448bf51347168aecb7d83496f40780223436c11dbf1db5d2eb47e291254"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
