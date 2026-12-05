class Zamantp < Formula
  desc "Small NTP server"
  homepage "https://github.com/mhmtkcn/zamantp"
  version "0.1.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_arm64.tar.gz"
      sha256 "9db0ce69b83d2aeab7b4395cb0cb81223511ce715ccad89edb065eef961f7411"
    end
    on_intel do
      url "https://github.com/mhmtkcn/zamantp/releases/download/v#{version}/zamantp_#{version}_linux_amd64.tar.gz"
      sha256 "0f4de2d69416aa0206e169bf4b0afd09f9698adea9a95d2e540febbccb536aa7"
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
