class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.30.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.1/claudish-darwin-arm64"
    sha256 "479638bb5812ff1239d49d170b9bee3362de007708e99c4c066b46e25fcc24bf"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.1/claudish-darwin-x64"
    sha256 "5c3ac966361396b1eea4c0f873409c05e8e62374fd3b7be27a908d03444cd6ef"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
