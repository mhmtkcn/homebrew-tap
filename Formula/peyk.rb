class Peyk < Formula
  desc "Small recursive-only DNS resolver"
  homepage "https://github.com/mhmtkcn/peyk-dns"
  version "0.7.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_arm64.tar.gz"
      sha256 "5fde059e692b5ffc42688a6521b1a9ece27937f06dd93c433181881854231c87"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_amd64.tar.gz"
      sha256 "adc9b65a7d93f1d8440ebce7dcc18ed5734b4c96933da1832ef90e38fa911a45"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_arm64.tar.gz"
      sha256 "7d1dc905e57728a2e0cb2ce9feb8d866a9d38183eeb4e33f07be3d6c3d4fa18b"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_amd64.tar.gz"
      sha256 "52609a588a625a30fa1dd7e7f74325084ce7c2362eede2c64366547e23cbc398"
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
