class Reckless < Formula
  desc "LSP server for Ledger CLI and HLedger"
  homepage "https://github.com/igbanam/reckless"
  version "1.2.1"
  license "MIT"

  # macOS: separate native binaries for Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-arm64.tar.gz"
      sha256 "47026d0bddbb223f2514f45cbae1f075b4cc4c2da3d1f48ece5fc3f4ed62d052"
    end

    on_intel do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-amd64.tar.gz"
      sha256 "7a8d2a1ad51ec37dd9c1d03910c0631a3883256bb405dd23826973f3af82bd09"
    end
  end

  # Linux (Intel/AMD64)
  on_linux do
    url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-linux-amd64.tar.gz"
    sha256 "ca9525a2386acb530977449549fda06686f88ed9270e7f1b383abebd268477a2"
  end

  # Windows is not supported by Homebrew; Windows users install with
  # Scoop from igbanam/scoop-bucket.

  def install
    # Since we downloaded a binary, we just install it to the bin folder
    bin.install "reckless"
  end

  test do
    # reckless is an LSP server (speaks over STDIN/STDOUT, no CLI flags),
    # so there's no --help output to assert on; just verify the install.
    assert_path_exists bin/"reckless"
    assert_predicate bin/"reckless", :executable?
  end
end
