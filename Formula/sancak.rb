class Sancak < Formula
  desc "Small announce-only BGP speaker for anycast services"
  homepage "https://github.com/mhmtkcn/sancak"
  version "1.3.1"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_arm64.tar.gz"
      sha256 "4215ff840666a2e5bd3fa507628e3d33ec93890ad8448ffe42cee52db741387b"
    end
    on_intel do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_amd64.tar.gz"
      sha256 "7ca26ef864bcf6f743f4905a0980a4361b84d5bcd3965e24608a0a44be868911"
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
