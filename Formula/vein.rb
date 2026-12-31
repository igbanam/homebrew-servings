class Vein < Formula
  desc "Rails-like web framework written in Blood"
  homepage "https://github.com/igbanam/vein"
  # Needed though `brew audit` on macOS calls it redundant: from the Linux file names Homebrew
  # reads 64 ("arm64") and 86.64 ("x86_64").
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/igbanam/vein/releases/download/v0.7.0/vein-0.7.0-macos-arm64.tar.gz"
      sha256 "6e360a7a12680311f1b41c6ac7cb9af1fdc89955b06c77e0fc8dbdb27dd47c12"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/igbanam/vein/releases/download/v0.7.0/vein-0.7.0-macos-arm64.tar.gz"
      sha256 "6e360a7a12680311f1b41c6ac7cb9af1fdc89955b06c77e0fc8dbdb27dd47c12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igbanam/vein/releases/download/v0.7.0/vein-0.7.0-linux-arm64.tar.gz"
      sha256 "843f8ff282da0970cd950a48a52799e38a7a54ecec753216046c1e1a8d0b6162"
    end
    on_intel do
      url "https://github.com/igbanam/vein/releases/download/v0.7.0/vein-0.7.0-linux-x86_64.tar.gz"
      sha256 "acca4fb49d1527875ac9c52e0c738d45806a049f35ee9b398faeac883da8e29f"
    end
  end

  def install
    if OS.linux? && OS::Linux::Glibc.system_version < "2.36"
      odie "vein's Linux binary needs glibc 2.36 or newer (Debian 12, Ubuntu 24.04). " \
           "On an older system, build it from source: https://igbanam.github.io/vein/docs/installation/#build-vein"
    end

    bin.install "vein"
    doc.install "README.txt", Dir["LICENSE-*"], "NOTICES-lexxy"
  end

  # Blood is not a depends_on: Vein needs the exact release it pins, and
  # anomalyco/tap carries another one.
  def caveats
    <<~EOS
      vein runs Blood to check, test and build apps, and needs Blood 0.0.25 exactly.
      Install Blood from https://blood-lang.org; it can download 0.0.25 itself.
      Blood also needs Clang 16 or newer, Git and, on Linux, lld.
    EOS
  end

  test do
    assert_match "vein #{version}", shell_output("#{bin}/vein about")
  end
end
