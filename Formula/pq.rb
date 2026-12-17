class Pq < Formula
  desc "Check post-quantum readiness of web, mail and DNS services"
  homepage "https://github.com/mhmtkcn/pq"
  url "https://github.com/mhmtkcn/pq/archive/f008cff4cdc00e37bf5df140a6e64b5d5d61ebcb.tar.gz"
  version "1.6.0-snapshot.20261214"
  sha256 "de03ff23a2dc7b0b24a98b382199bcbefba36606f5854079cbe778baf09493eb"
  license "Apache-2.0"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "."
  end

  test do
    assert_match "1.6.0", shell_output("#{bin}/pq version")
  end
end
