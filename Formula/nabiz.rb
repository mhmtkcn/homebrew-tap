class Nabiz < Formula
  desc "Linux health monitoring watchdog"
  homepage "https://github.com/mhmtkcn/nabiz"
  url "https://github.com/mhmtkcn/nabiz/archive/d329fe1d00c636d17217cb0dc203b0723c7871cf.tar.gz"
  version "0.3.0-snapshot.20261213"
  sha256 "7d3e868f1d76876649d6870957c3f96d7f1f69d8aa9235a762939d6c485c8a47"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on :linux

  def install
    system "go", "build", *std_go_args, "./cmd/nabiz"
    pkgshare.install "config.example.json"
  end

  test do
    assert_match "0.3.0-dev", shell_output("#{bin}/nabiz version")
  end
end
