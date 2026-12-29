class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.18.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.0/meroku_Darwin_x86_64.tar.gz"
      sha256 "81f57378c20bbdb17a1fcaa0c632d43edf2c6a1acade4f566cc198d46ccf6680"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.0/meroku_Darwin_arm64.tar.gz"
      sha256 "87923dee6dbbf69be854153028be85ea1f46a2ab97050f40d22c4c7a6edbcdfc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.0/meroku_Linux_x86_64.tar.gz"
      sha256 "bd4a49503a8cd52fdd6c47bc663026dcec1df7b58fc10014f28bd3d77db5c1d0"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.0/meroku_Linux_arm64.tar.gz"
      sha256 "1f6e38eb4c552415a696373a58ccbed4e8ac64de535e20d91ad8b3d547cd8427"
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
