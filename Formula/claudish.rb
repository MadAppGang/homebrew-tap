class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.8.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.8.0/claudish-darwin-arm64"
    sha256 "f2c364ff5c62f21f8acf7a037f1dcda5cb59680d575b1546ebacae8472954cc0"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.8.0/claudish-darwin-x64"
    sha256 "084173e3c42229ff23d1bf1975b6a6ed7ff1659690c65a44ff3739258ef26f6d"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
