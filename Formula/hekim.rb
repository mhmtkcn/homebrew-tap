class Hekim < Formula
  desc "Report critical security updates on Linux hosts"
  homepage "https://github.com/mhmtkcn/hekim"
  version "1.4.0"
  license "BSD-3-Clause"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/mhmtkcn/hekim/releases/download/v#{version}/hekim-linux-arm64", using: :nounzip
      sha256 "311c0aa39d7c2f2a9d6f705ec7de5104f338ac676487bb0f07e545fb9326eb27"
    end
    on_intel do
      url "https://github.com/mhmtkcn/hekim/releases/download/v#{version}/hekim-linux-amd64", using: :nounzip
      sha256 "88089ddcd43d7a4357e20fd284093491afea11f2aece76af65fe440f54c85513"
    end
  end

  def install
    bin.install Dir["hekim-linux-*"].fetch(0) => "hekim"
  end

  test do
    assert_match "hekim #{version}", shell_output("#{bin}/hekim version")
  end
end
