class Kalkan < Formula
  desc "Audit Linux host configuration and preview hardening changes"
  homepage "https://github.com/mhmtkcn/kalkan"
  url "https://github.com/mhmtkcn/kalkan/archive/cb6798558dee7e13ee2d8206a42eb68ec9b5e455.tar.gz"
  version "0.1.0-snapshot.20261217"
  sha256 "e1cad236716cfca5e36b0dea2992fba68eb508232ff08f88a4ca2cd16e6c3dd6"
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
