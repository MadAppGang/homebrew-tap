class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.1.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.2/claudish-darwin-arm64"
    sha256 "20b1421bd911f1b2cfedfa79816a3579bab575c752f47f9cd20616bcb93c143e"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.1.2/claudish-darwin-x64"
    sha256 "d9c28f1b88e96616557590a4719b002419da7b32ac9cf948c5306f7e8d271072"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
