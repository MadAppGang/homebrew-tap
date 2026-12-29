class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.18.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.1/meroku_Darwin_x86_64.tar.gz"
      sha256 "dc76a544e67714e5c7cc3b4776f44a2a0d6f2be6451d614e7997aa79b1a66d8f"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.1/meroku_Darwin_arm64.tar.gz"
      sha256 "220118af54328f707480518ee665eb38a2af4af8d0ce4880f210e496144cd803"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.1/meroku_Linux_x86_64.tar.gz"
      sha256 "283037dc21d6becb5bd6f3d79d690343a27e2c1a44fbee6d2feeec48ee699293"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.18.1/meroku_Linux_arm64.tar.gz"
      sha256 "2efd7e1fc447e8ce7f014d123bb9f7178c299053d60da53a423cdba4bef9823a"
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
