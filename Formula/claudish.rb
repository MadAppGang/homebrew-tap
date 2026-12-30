class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.6"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.6/claudish-darwin-arm64"
    sha256 "ebd9849264bba9b3b7b4dd001a8eb3e438ce787cf97569b3f7713e9604b7d73d"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.6/claudish-darwin-x64"
    sha256 "535aa5653c9bf79b3dfe0a74308609bc77164e9f1daecfa9d7536a0a059d36d3"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
