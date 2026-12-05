class Ferman < Formula
  desc "Small authoritative-only DNS server"
  homepage "https://github.com/mhmtkcn/ferman-dns"
  version "0.5.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_arm64.tar.gz"
      sha256 "d6519e723c1e4349b2662a48bbb33c0087fb33a77a406723944eb360446515b6"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_amd64.tar.gz"
      sha256 "ec6d7b064d62810a81c4fe844ad94c36a4aeb98ad9e7e56e691d10fa80c63f16"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_arm64.tar.gz"
      sha256 "7f752146f75bc2179e9fffa50c6ad27784e5ece178a84033e136aca425cc4d7a"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_amd64.tar.gz"
      sha256 "97bea48ebf8914862b304319ae425bcb7f415d87edef1436b8d7b14269a13d46"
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
