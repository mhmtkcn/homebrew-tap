class Ferman < Formula
  desc "Small authoritative-only DNS server"
  homepage "https://github.com/mhmtkcn/ferman-dns"
  version "0.6.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_arm64.tar.gz"
      sha256 "e8af66803df81d48a0bea089c1d3237fb818d5bda15e0d277d15f627e7f599fd"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_amd64.tar.gz"
      sha256 "e2d435dac0f3ed03ab880cbcb81c365869af6ba4b2171ab400543e11f3a91adf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_arm64.tar.gz"
      sha256 "2db01cda7e5ac4bb5d95a68e2965fe905adca364f269dd7a14cb11538dade7ea"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_amd64.tar.gz"
      sha256 "0633850cc3eb1980c461f01b3e1995690ba631120d035c933ea919e04fface52"
    end
  end

  def install
    bin.install "ferman"
    man8.install "man/ferman.8"
    doc.install "zones/example.com.zone"
  end

  test do
    assert_match "ferman #{version}", shell_output("#{bin}/ferman -version")
  end
end
