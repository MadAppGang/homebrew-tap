class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.14.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.14.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "840ad05cb9d870dad2c906c0e4d366c7b55f99ad032e1693ddea94877bee1864"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.14.0/meroku_Darwin_arm64.tar.gz"
      sha256 "2cf97f24f8cf63a10d1d0c6cd2f48451f3d43e0d1d70385e5db6c26d2fbf8fc0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.14.0/meroku_Linux_x86_64.tar.gz"
      sha256 "b0c711eea821a543606fcf55079b96e17babeec0c7280d5a16590f47b5e0b4f6"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.14.0/meroku_Linux_arm64.tar.gz"
      sha256 "d9c20e8d6c4e23b7962c9dc82b31083ff8b1db91844128ddb4c402a3e075e60a"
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
