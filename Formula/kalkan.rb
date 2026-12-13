class Kalkan < Formula
  desc "Audit Linux host configuration and preview hardening changes"
  homepage "https://github.com/mhmtkcn/kalkan"
  url "https://github.com/mhmtkcn/kalkan/archive/79376aab6aced119f3fc7277f464845c77cd3fc2.tar.gz"
  version "0.1.0-snapshot.20261212"
  sha256 "ae38efaf47d2d58360535efd04c35638c5c7a9953dee084f1e65f1c9f7198289"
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
