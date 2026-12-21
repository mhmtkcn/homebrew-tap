class Peyk < Formula
  desc "Small recursive-only DNS resolver"
  homepage "https://github.com/mhmtkcn/peyk-dns"
  version "0.7.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_arm64.tar.gz"
      sha256 "6ceb15eea82099e86936de526c8bc1d527fdb464e6bd3e4c47e882466853be96"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_amd64.tar.gz"
      sha256 "efdc7ddd572eb6b292a7abf924d293a1f6a7b4a967db014f1d3f3deda4e4fdbd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_arm64.tar.gz"
      sha256 "f703cae305a5e05a672f231873cf448f1184c85b726d61ad4ae2657d5fa8f2e3"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_amd64.tar.gz"
      sha256 "683d897aae6979950df9f99b44395138ae08ab452e070e374cdc79368fc349e4"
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
