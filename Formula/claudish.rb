class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.5"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.5/claudish-darwin-arm64"
    sha256 "01f86df4b62b73a8c50b364fb1a1b995690ca8433e82699227d4d7fccd61a10b"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.5/claudish-darwin-x64"
    sha256 "c933b56e6ba7d29288d94a3c32437490880ab6b1172b53a59a784350822c9a07"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
