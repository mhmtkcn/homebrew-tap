class Sancak < Formula
  desc "Small announce-only BGP speaker for anycast services"
  homepage "https://github.com/mhmtkcn/sancak"
  version "1.2.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_arm64.tar.gz"
      sha256 "e3307414da8000ee061a5423144c32784f696ce5755d00a0d56bac3ef0f723ff"
    end
    on_intel do
      url "https://github.com/mhmtkcn/sancak/releases/download/v#{version}/sancak_#{version}_linux_amd64.tar.gz"
      sha256 "7d8a5b9a6bb19f9449f7fc99b260578ab24733d7733958b257e03ec8ac1505ec"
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
