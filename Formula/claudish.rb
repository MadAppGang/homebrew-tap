class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.32.4"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.4/claudish-darwin-arm64"
    sha256 "1a749bf019710deb7ad6354b79fab61633b79aff89666af7681b8a383be2fefa"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.32.4/claudish-darwin-x64"
    sha256 "29888b4dda2b655997d9b035f54403a7c7a0c4ade57498780b5df579a9517b65"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
