class Zamantp < Formula
  desc "Small NTP server"
  homepage "https://github.com/mhmtkcn/zamantp"
  version "0.3.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_arm64.tar.gz"
      sha256 "8b9bba1ba4b960fd212d7d33503e5cfcc28b7464243535821755d336b2c98964"
    end
    on_intel do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_amd64.tar.gz"
      sha256 "c014e48f0226ad58c1f201fd71f0ef5743b9e08dc640797043a700496f7f8006"
    end
  end

  def install
    bin.install "zamantp"
    man8.install "man/zamantp.8"
  end

  test do
    assert_match "zamantp #{version}", shell_output("#{bin}/zamantp -version")
  end
end
