class Reckless < Formula
  desc "LSP server for Ledger CLI and HLedger"
  homepage "https://github.com/igbanam/reckless"
  version "1.2.2"
  license "MIT"

  # macOS: separate native binaries for Apple Silicon and Intel.
  on_macos do
    on_arm do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-arm64.tar.gz"
      sha256 "e3f826330d1ff37b83ae3ac1a7eba9076db8935c3f262d47b7d839720a5ed311"
    end

    on_intel do
      url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-darwin-amd64.tar.gz"
      sha256 "0905e58592add3905797be044087c8800d184470f9c60b11cca6dd664be81d31"
    end
  end

  # Linux (Intel/AMD64)
  on_linux do
    url "https://github.com/igbanam/homebrew-servings/releases/download/v#{version}/reckless-linux-amd64.tar.gz"
    sha256 "cde12aea22fb3c45a29573a75ea9c522745ebf410879a11839a00f13e3010aad"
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
