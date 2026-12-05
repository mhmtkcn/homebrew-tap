class Ferman < Formula
  desc "Small authoritative-only DNS server"
  homepage "https://github.com/mhmtkcn/ferman-dns"
  version "0.1.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_arm64.tar.gz"
      sha256 "e8444e4847c2598d7d2d22a7d641a6e01139d08aabec1c4f955c1015179c1df2"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_amd64.tar.gz"
      sha256 "9743a6b69bc696dfb9b903e90ba2fc2eef0265af38a723521f2b3cb9c8413f46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_arm64.tar.gz"
      sha256 "8be1c27e820b2804e9513adab320c8ace23d6dad6a5340a4ecdf44bf9d1e8da1"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_amd64.tar.gz"
      sha256 "173d999d68f6552ba2cf6825c4eec265af05cde28cf423fa78ab28a6b9fe36fe"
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
