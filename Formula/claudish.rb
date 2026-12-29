class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.6.3"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.3/claudish-darwin-arm64"
    sha256 "10ea15df4312f7d9ac53e4b77fa9303800f69b6b472aa9f41031c3386b2f72bd"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.6.3/claudish-darwin-x64"
    sha256 "ca88b18540daf48101fafd707acfc3c6dabafd22fc9fbb95ebdb7fc310ba0897"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
