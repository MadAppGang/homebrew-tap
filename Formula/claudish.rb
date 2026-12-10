class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.0.0"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.0.0/claudish-darwin-arm64"
    sha256 "29005b0e31fe33a7afe25f845b126fd2f00fc4fb1f83c6e103fd25786977a0c5"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.0.0/claudish-darwin-x64"
    sha256 "e78a3fe14fdcc70ff670a1cfb1efd9706320429584a62357541278eda438c22a"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
