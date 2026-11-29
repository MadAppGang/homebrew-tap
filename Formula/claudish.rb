class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.30.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.0/claudish-darwin-arm64"
    sha256 "b0ba36e6cc6fd8c40701e8bd0eed63b01453ea98f5f78b6b7809143962b0766e"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.0/claudish-darwin-x64"
    sha256 "8f73908260867689c338df0dcb89bac6560133e57587722416ea08125f4e72bb"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
