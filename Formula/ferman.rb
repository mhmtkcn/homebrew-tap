class Ferman < Formula
  desc "Small authoritative-only DNS server"
  homepage "https://github.com/mhmtkcn/ferman-dns"
  version "0.8.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_arm64.tar.gz"
      sha256 "92fa0926cc36decad189f3324d21275c6c89e46e29a1ae434b48911943f0ca59"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_darwin_amd64.tar.gz"
      sha256 "c7f50c5b82bf57dba759dbd771ed000b45fce68e582376ddb801d5ce279c3c3c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_arm64.tar.gz"
      sha256 "5a9e4cf427ddeafdd971264f11a99f14a8c06c935218c4eac6ec069df0486bbc"
    end
    on_intel do
      url "https://github.com/mhmtkcn/ferman-dns/releases/download/v#{version}/ferman_#{version}_linux_amd64.tar.gz"
      sha256 "5ffa070a278971ae6c55030beb59b4e2586422e0b7c60e4e7b07c02232e9cf8f"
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
