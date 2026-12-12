class Zamantp < Formula
  desc "Small NTP server"
  homepage "https://github.com/mhmtkcn/zamantp"
  version "0.4.1"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_arm64.tar.gz"
      sha256 "1adc51a43c42785b5f6f153e6a347e51a3e72f0c8593de0cd07527f906c923d8"
    end
    on_intel do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_amd64.tar.gz"
      sha256 "7b56c9e9fd9b929cd2e374beac4d883b822b23377ed05bcda8b5d586965a2188"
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
