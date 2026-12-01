class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "14.30.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.2/claudish-darwin-arm64"
    sha256 "3d11746f3401e3129b5ae5d4b0d6221a7dc3cf38c142083b971f1b4abe29a391"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v14.30.2/claudish-darwin-x64"
    sha256 "430ee4ff3db79ac2830376cf58cb22a2fc90e106691a446cc1d7b71b068406e7"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
