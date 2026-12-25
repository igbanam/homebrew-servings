class HledgerCal < Formula
  desc "Calendar view of income and expenses for HLedger"
  homepage "https://github.com/igbanam/hledger-cal"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/igbanam/hledger-cal/releases/download/v0.1.1.0/hledger-cal-v0.1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "753b463e7d6c5c26adab8490b629ddb9244124a555a02fcf104aafff80987f16"
    end
    if Hardware::CPU.arm?
      url "https://github.com/igbanam/hledger-cal/releases/download/v0.1.1.0/hledger-cal-v0.1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "37187b5940dc851094e683a7789f1e3181e996a04948224b35b14f7b2aa45fc4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/igbanam/hledger-cal/releases/download/v0.1.1.0/hledger-cal-v0.1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e22fd271658ea3b4f5ad3dd6fc950d6ed9fe0149a34d721031ac394d6f9f9127"
    end
    if Hardware::CPU.arm?
      url "https://github.com/igbanam/hledger-cal/releases/download/v0.1.1.0/hledger-cal-v0.1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90438299b64e831bd155c81be8f28b7bb05d3d24fd75b3c5785991c17f160139"
    end
  end

  def install
    bin.install "hledger-cal"
  end

  def caveats
    <<~EOS
      hledger-cal is an hledger add-on. With hledger installed, run it as:
        hledger cal
    EOS
  end

  test do
    assert_equal "hledger-cal #{version}\n", shell_output("#{bin}/hledger-cal --version")
  end
end
