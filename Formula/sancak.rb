class Sancak < Formula
  desc "Small announce-only BGP speaker for anycast services"
  homepage "https://github.com/mhmtkcn/sancak"
  version "1.1.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_arm64.tar.gz"
      sha256 "db66ab3a8c830ac96b65049ffd5e6625deaa276dbf4613857a11ab8055c3fc5d"
    end
    on_intel do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_amd64.tar.gz"
      sha256 "6489f5f2b8ca4a267eabbaf4810716a37b4db1296700c773a191f4a2196f38cf"
    end
  end

  def install
    bin.install "sancak"
    man8.install "man/sancak.8"
    pkgshare.install "sancak.conf.example"
  end

  test do
    assert_match "sancak #{version}", shell_output("#{bin}/sancak -version")
  end
end
