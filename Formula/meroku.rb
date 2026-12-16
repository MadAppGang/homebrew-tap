class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.17.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.17.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "3cf0306c89870d64d027eaf9f36aafcc743081a89c79b52019eadb13ce3b0a5c"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.17.0/meroku_Darwin_arm64.tar.gz"
      sha256 "a31e2db8daabba47b093825498de1ce46c24e893f5136e34fc717426ff590424"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.17.0/meroku_Linux_x86_64.tar.gz"
      sha256 "4239a0e759544d73636a2083e5919c0348ec160374f0efd92b6c997709da6f59"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.17.0/meroku_Linux_arm64.tar.gz"
      sha256 "5d0d8ca89c477094befbd5c1f36db22509faf33288abf25b6bd94bb0c695a401"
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
