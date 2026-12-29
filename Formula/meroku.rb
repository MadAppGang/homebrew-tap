class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.19.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.19.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "c97b5b76b438f2a16ea965e105a16ea96d003d45d902587d56422d5a38c2f1b0"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.19.0/meroku_Darwin_arm64.tar.gz"
      sha256 "ffa72444bf345d5200fe2593eea868e36d45c07c21f2d703bef1b10e227741d1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.19.0/meroku_Linux_x86_64.tar.gz"
      sha256 "359762d04cd1f0a26ec52ed471720420deab023f62089c16a11aaa5b736fc832"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.19.0/meroku_Linux_arm64.tar.gz"
      sha256 "09599bec9aad68bda917d070409730dbd4f97ddc80ad362d8a74c477f285fec2"
    end
  end

  depends_on "terraform" => :optional

  def caveats
    <<~CAVEATS
      meroku downloads the Terraform version each environment needs, checks
      HashiCorp's signature and checksum, and keeps it in its own cache.
      You do not need to install Terraform. A terraform on your PATH is used
      only when its version is exactly the one an environment needs.
    CAVEATS
  end

  def install
    bin.install Dir["meroku*"].first => "meroku"
  end

  test do
    assert_match "meroku", shell_output("#{bin}/meroku --version")
  end
end
