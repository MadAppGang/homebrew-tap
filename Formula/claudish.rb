class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.3.3"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.3/claudish-darwin-arm64"
    sha256 "c64356aebdfd0aa915b589ab71a3776cfc478a840ffea556890cea27a8e2eb3e"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.3.3/claudish-darwin-x64"
    sha256 "15a6d05b0daed6e5d2afc6064db9ae8fb50786f95820a42ea415c8d3a3dff143"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
