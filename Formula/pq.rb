class Pq < Formula
  desc "Check post-quantum readiness of web, mail and DNS services"
  homepage "https://github.com/mhmtkcn/pq"
  url "https://github.com/mhmtkcn/pq/archive/cd4389021bcb79cc8d8aac132a8abf237685c4a3.tar.gz"
  version "1.6.0-snapshot.20261213"
  sha256 "912b924f4753585ab8c57810b5fcd96deabd2307b518046a661a95f0c8925ab2"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/pq version")
  end
end
