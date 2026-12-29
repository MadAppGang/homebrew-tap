class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.6.1"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.1/claudish-darwin-arm64"
    sha256 "c4b61e87904e8ab2a9ef0124c5558d8874ebba5512d0413adf2a4d8d98742422"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.1/claudish-darwin-x64"
    sha256 "45a5bce4603e35db5be84a7a8ae3f23c3f1c2808d1e68536dbd0e62c55afa2e7"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
