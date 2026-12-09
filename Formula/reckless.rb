class Reckless < Formula
  desc "LSP server for Ledger CLI and HLedger"
  homepage "https://github.com/igbanam/reckless"
  version "1.1.0"
  license "MIT"

  # macOS: separate native binaries for Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-arm64.tar.gz"
      sha256 "828b868d02437c3c502ca334abd819b58f55fa96a989f1c063bfdcd68ea6fbee"
    end

    on_intel do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-amd64.tar.gz"
      sha256 "b457400a08b453d9f893bcbf061605362393401cda586383c7146f705668ea6d"
    end
  end

  # Linux (Intel/AMD64)
  on_linux do
    url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-linux-amd64.tar.gz"
    sha256 "faee27246f44238adae99484e02425838355350eb98110ae727776e2e8c44730"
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
