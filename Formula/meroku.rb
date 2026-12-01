class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.15.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.15.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "d9611409f4f8e2731879b9660dc775a1954f57e1ba8948bacd8be316890fd1a0"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.15.0/meroku_Darwin_arm64.tar.gz"
      sha256 "4f7468b89a2359eb5fc6562664bfe6d1930fbbdba3f5a0e2be3c7398d53bd51b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.15.0/meroku_Linux_x86_64.tar.gz"
      sha256 "32f985aa1332c5de693adcab289de36e7978d281705f1ba8dbcfd007b6c606ea"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.15.0/meroku_Linux_arm64.tar.gz"
      sha256 "12d5a16d262f47d864aa0fd94f4e908e722d9e91619d5dd7df037c8e08ea39e4"
    end
  end

  depends_on "terraform" => :optional
  depends_on "opentofu" => :optional

  def install
    bin.install Dir["meroku*"].first => "meroku"
  end

  test do
    assert_match "meroku", shell_output("#{bin}/meroku --version")
  end
end
