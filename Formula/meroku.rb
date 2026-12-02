class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.16.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "2174973884c99b01ef1e2918dbb943e00a76f7c3b673ad5b7e6a3469ac4f69d1"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.0/meroku_Darwin_arm64.tar.gz"
      sha256 "16e7c5b7323b3e0b3dbcf13845bcd019f2588398afc48851d6471db2ec97e72a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.0/meroku_Linux_x86_64.tar.gz"
      sha256 "a4b2b4f9dcfac1a9f1405da81abfac888d266f0903c2a129af53f6a5c984912d"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.0/meroku_Linux_arm64.tar.gz"
      sha256 "319100c1fbcba90c5e91b1992d6a0403aace0f6f659225e5de3ed042e448c1fd"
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
