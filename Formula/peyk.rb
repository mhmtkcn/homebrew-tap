class Peyk < Formula
  desc "Small recursive-only DNS resolver"
  homepage "https://github.com/mhmtkcn/peyk-dns"
  version "0.1.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_arm64.tar.gz"
      sha256 "cd61e475cc41e0472c93c4c17ded09f9a530bb66aff67ce6e986995c5a471fa4"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_darwin_amd64.tar.gz"
      sha256 "80ff99c8d1c21640f6cdf18884d428d9493727afb2b404cf6ab638bf252dea28"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_arm64.tar.gz"
      sha256 "b8c395bdab0a26f9bde90bfcdafb463e031a19a87f93fb2db73f994b01c7c044"
    end
    on_intel do
      url "https://github.com/mhmtkcn/peyk-dns/releases/download/v#{version}/peyk_#{version}_linux_amd64.tar.gz"
      sha256 "2764863b74ddc91833e47feee5a1cbb708f57c5c469387be977be3c879b85219"
    end
  end

  def install
    bin.install "peyk"
    man8.install "man/peyk.8"
  end

  test do
    assert_match "peyk #{version}", shell_output("#{bin}/peyk -version")
  end
end
