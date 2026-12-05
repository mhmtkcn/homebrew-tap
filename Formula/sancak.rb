class Sancak < Formula
  desc "Small announce-only BGP speaker for anycast services"
  homepage "https://github.com/mhmtkcn/sancak"
  version "1.3.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_arm64.tar.gz"
      sha256 "85026f13cbc741ef3010580455a220bef311dc7163e1db7ff4dfcac41aea0ac6"
    end
    on_intel do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_amd64.tar.gz"
      sha256 "de04f675bfddcaced186b3803b0d35f199bbfa4da541fe205f178eec097d0eac"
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
