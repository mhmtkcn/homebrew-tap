class Nabiz < Formula
  desc "Linux health monitoring watchdog"
  homepage "https://github.com/mhmtkcn/nabiz"
  url "https://github.com/mhmtkcn/nabiz/archive/20198bbcf5ea8de70eea69ea1d83502867f6983d.tar.gz"
  version "0.4.0-snapshot.20261213"
  sha256 "013d5dde4822b425acca6644bf53ba1edb2665553047e0e45ef0646e06a41429"
  license "Apache-2.0"

  depends_on "go" => :build
  depends_on :linux

  def install
    system "go", "build", *std_go_args, "./cmd/nabiz"
    pkgshare.install "config.example.json"
  end

  test do
    assert_match "0.4.0-dev", shell_output("#{bin}/nabiz version")
  end
end
