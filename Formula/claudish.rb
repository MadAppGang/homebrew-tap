class Claudish < Formula
  desc "Multi-model AI CLI - run Claude Code with any model"
  homepage "https://github.com/MadAppGang/claudish"
  version "15.7.2"
  license "MIT"

  on_arm do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.2/claudish-darwin-arm64"
    sha256 "7715eb8ef807ce23e8a13fb8d2dbf2e5d36aa6e367f970a94f67260cb4775f61"
  end

  on_intel do
    url "https://github.com/MadAppGang/claudish/releases/download/v15.7.2/claudish-darwin-x64"
    sha256 "a761dccee37ecdc43f7ceaf228edfef48da9379c648b0bcfbc71239a839795e2"
  end

  def install
    binary = "claudish-darwin-#{Hardware::CPU.arch == :arm64 ? "arm64" : "x64"}"
    bin.install binary => "claudish"
  end

  test do
    assert_match "claudish", shell_output("#{bin}/claudish --version")
  end
end
