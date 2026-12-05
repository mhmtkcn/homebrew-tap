class Peyk < Formula
  desc "Small recursive-only DNS resolver"
  homepage "https://github.com/mhmtkcn/peyk-dns"
  version "0.4.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_arm64.tar.gz"
      sha256 "2067b5bcbd361b68f9c466a8e5b0f198c897b2507f25b63be162df74278bb244"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_amd64.tar.gz"
      sha256 "b66fa69b62153f7cbd98789619fa02700dbb9b95693da2a6b9bb288aab9e7f9e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_arm64.tar.gz"
      sha256 "b1128a50c425c092b61577f9f3c33ae1ffa325e19ef5f5e8be58b63b54107a2f"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_amd64.tar.gz"
      sha256 "7d098e78a4512234cbce417ad08e78a62d5d94ebb37ff6a72d8d8ce93eb814d0"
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
