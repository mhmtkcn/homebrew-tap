class Derbent < Formula
  desc "BGP routing diagnostics web server"
  homepage "https://github.com/mhmtkcn/derbent"
  url "https://github.com/mhmtkcn/derbent/archive/fb02fb8e00d71e5c6d5cc9d8a4e5255ca5aec4ab.tar.gz"
  version "0.4.0-snapshot.20261213"
  sha256 "ecd9c6ba735773f5bd117a843b522b268f97036a7307ecceca0d42aba01ad5a8"
  license "BSD-3-Clause"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.buildRevision=fb02fb8e00d7 -X main.buildDate=2026-12-13T15:35:54Z"
    system "go", "build", *std_go_args(ldflags: ldflags), "."
  end

  test do
    port = free_port
    pid = spawn({ "LISTEN_ADDR" => "127.0.0.1:#{port}" }, bin/"derbent")
    begin
      response = shell_output("curl -fsS --retry 5 --retry-connrefused http://127.0.0.1:#{port}/api/v1/version")
      assert_equal "0.4.0", JSON.parse(response).fetch("version")
    ensure
      Process.kill("TERM", pid)
      Process.wait(pid)
    end
  end
end
