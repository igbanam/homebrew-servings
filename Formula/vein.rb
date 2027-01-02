class Vein < Formula
  desc "Rails-like web framework written in Blood"
  homepage "https://github.com/igbanam/vein"
  # Needed though `brew audit` on macOS calls it redundant: from the Linux file names Homebrew
  # reads 64 ("arm64") and 86.64 ("x86_64").
  version "0.8.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/igbanam/vein/releases/download/v0.8.0/vein-0.8.0-macos-arm64.tar.gz"
      sha256 "a2307e42d37e41660d9ef42b68fcb692d9e3694421ab8c5bb5f862fde8dc150b"
    end
    # Intel Macs are refused by depends_on above; this URL only lets brew load the formula there.
    on_intel do
      url "https://github.com/igbanam/vein/releases/download/v0.8.0/vein-0.8.0-macos-arm64.tar.gz"
      sha256 "a2307e42d37e41660d9ef42b68fcb692d9e3694421ab8c5bb5f862fde8dc150b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/igbanam/vein/releases/download/v0.8.0/vein-0.8.0-linux-arm64.tar.gz"
      sha256 "15cabaa272b73692ec63c2ce6d77fefc2394c275dba35e569ef6a10484258885"
    end
    on_intel do
      url "https://github.com/igbanam/vein/releases/download/v0.8.0/vein-0.8.0-linux-x86_64.tar.gz"
      sha256 "2e5ab097a4b4e5ef502040d01ab4eb556aec3e2574c0a6426feb22bc4753fd06"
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
      vein runs Blood to check, test and build apps, and needs Blood 0.0.30 exactly.
      Install Blood from https://blood-lang.org; it can download 0.0.30 itself.
      Blood also needs Clang 18 or newer on arm64 (Apple Clang 17 on a Mac), Clang 16 or
      newer on x86-64, Git and, on Linux, lld.
    EOS
  end

  test do
    assert_match "vein #{version}", shell_output("#{bin}/vein about")
  end
end
