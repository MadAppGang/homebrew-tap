class Meroku < Formula
  desc "Easy infrastructure management"
  homepage "https://github.com/MadAppGang/meroku"
  version "6.16.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.1/meroku_Darwin_x86_64.tar.gz"
      sha256 "b36e3d0419a3a497e19cfc0a001e8564cc5825ee8c5c90104f7bf8fbcb35f450"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.1/meroku_Darwin_arm64.tar.gz"
      sha256 "21d856787f50a94ca1736b654756fde39ea8a1e85d1c54cdcc14f6e2467968da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.1/meroku_Linux_x86_64.tar.gz"
      sha256 "3fddf4506c2485fdfaab937631f855b44483605eabfb9a36f7d2245635323041"
    end
    on_arm do
      url "https://github.com/MadAppGang/meroku/releases/download/v6.16.1/meroku_Linux_arm64.tar.gz"
      sha256 "b4dfeb89599a5d09ace76d17230b3a4586cc3c35ee121e202b692c89eaf39014"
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
