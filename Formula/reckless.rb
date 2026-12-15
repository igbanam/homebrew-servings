class Reckless < Formula
  desc "LSP server for Ledger CLI and HLedger"
  homepage "https://github.com/igbanam/reckless"
  version "1.2.0"
  license "MIT"

  # macOS: separate native binaries for Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-arm64.tar.gz"
      sha256 "10a52c6bb09603fa17a330fb4fe38594cd5bdf2669abdf960ec359b73366fe50"
    end

    on_intel do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-amd64.tar.gz"
      sha256 "ba1c6ad435b2419dd86da88b4f43df6e4f8a3b8427f679bf7f7b93fcb236675f"
    end
  end

  # Linux (Intel/AMD64)
  on_linux do
    url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-linux-amd64.tar.gz"
    sha256 "8eb765da2c8333d9db2c84070fad5b9d554c1c876402cf60a08588206e41b059"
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
