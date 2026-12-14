class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.3.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.0/claudish-darwin-arm64"
    sha256 "7005496eae0ce17cf5e7e460a9f0abc2e4e42e0a7026e5445c73fdcc0f12b8d8"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.0/claudish-darwin-x64"
    sha256 "9a15191484190c04069d9ac60681a8da531040cece6b1ad55d803a7c1eda2bfd"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
