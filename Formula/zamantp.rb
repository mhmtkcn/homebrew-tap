class Zamantp < Formula
  desc "Small NTP server"
  homepage "https://github.com/mhmtkcn/zamantp"
  version "0.4.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_arm64.tar.gz"
      sha256 "a538f0241d5dff59941b53634a895f971399bd31bcf8c2a32e7c1f02df1259d2"
    end
    on_intel do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_amd64.tar.gz"
      sha256 "8532c7b514245d7be65991628ae496c1fe62ac30357486692bf70e54c0d30bc4"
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
