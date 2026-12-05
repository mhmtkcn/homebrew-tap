class Peyk < Formula
  desc "Small recursive-only DNS resolver"
  homepage "https://github.com/mhmtkcn/peyk-dns"
  version "0.5.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_arm64.tar.gz"
      sha256 "fcdbca4e58cf99e933158b3b1097f7e5d7062cc58f6254dc90889c02cc6d4576"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_amd64.tar.gz"
      sha256 "6d5f50b37b6cfa0fd803867509f7db741039bd51d243e100afa37e2dffc032d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_arm64.tar.gz"
      sha256 "5ebb7682c9870ba00bae26dbd687794ba6c53d53ea58769946b802195b5967c2"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_amd64.tar.gz"
      sha256 "05471f56dd739a3e32b6050ec2f9f15ce0da5b564d8115f9a65d0b03fed79ed3"
    end
  end

  def install
    bin.install "peyk"
    man8.install "man/peyk.8"
    pkgshare.install "peyk.conf"
  end

  test do
    assert_match "peyk #{version}", shell_output("#{bin}/peyk -version")
  end
end
