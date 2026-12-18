class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.3.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.2/claudish-darwin-arm64"
    sha256 "ab167ff6b974ed3467dc8e9e9980f165c770db0854bc7eea1f8049998c29aec3"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.2/claudish-darwin-x64"
    sha256 "74b3bc6508a23a7422599aad525a1dac14064f16847cb500cec0eedc5182e91a"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
