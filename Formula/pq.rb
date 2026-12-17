class Pq < Formula
  desc "Check post-quantum readiness of web, mail and DNS services"
  homepage "https://github.com/mhmtkcn/pq"
  url "https://github.com/mhmtkcn/pq/archive/ae07cdf420b45194dd9ea8fbd6252dd67a457a59.tar.gz"
  version "1.6.0-snapshot.20261217"
  sha256 "0b762439e840a6d61839346363c2474ce44920412a1fb482713e877b615bff43"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/pq version")
  end
end
