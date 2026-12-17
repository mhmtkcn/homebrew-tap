class Kalkan < Formula
  desc "Audit Linux host configuration and preview hardening changes"
  homepage "https://github.com/mhmtkcn/kalkan"
  url "https://github.com/mhmtkcn/kalkan/archive/7355cee39eab0d718109dd723f32187159618a1d.tar.gz"
  version "0.1.0-snapshot.20261213"
  sha256 "1b220f456ebe2ec5830de05dcd8eb3d1cfd59ee12c0a9560ef7a4cf78bad9ab2"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on :linux

  def install
    system "go", "build", *std_go_args, "./cmd/kalkan"
  end

  test do
    assert_match "0.1.0-dev", shell_output("#{bin}/kalkan version")
  end
end
