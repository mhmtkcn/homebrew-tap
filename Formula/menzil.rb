class Menzil < Formula
  desc "Visual traceroute server and map interface"
  homepage "https://github.com/mhmtkcn/menzil"
  url "https://github.com/mhmtkcn/menzil/archive/f08906550f229a612e543fa55aeb825dd99b2b43.tar.gz"
  version "1.3.0"
  revision 1
  sha256 "409eadb984df646d0b402d6aca0376e7fe869c6ed0dae5408cea61d2aee34f03"
  license "BSD-3-Clause"

  depends_on "mtr"
  depends_on "python@3.14"

  def install
    libexec.install "menzil.py", "mmdb.py", "cities.py", "cables.py"
    pkgshare.install "web", "nginx.conf.example"
    (bin/"menzil").write <<~EOS
      #!/bin/sh
      export PATH="#{Formula["mtr"].opt_sbin}:#{Formula["mtr"].opt_bin}:$PATH"
      export MENZIL_DB_DIR="${MENZIL_DB_DIR:-#{var}/menzil}"
      exec "#{Formula["python@3.14"].opt_bin}/python3.14" "#{libexec}/menzil.py" "$@"
    EOS
  end

  def post_install
    (var/"menzil").mkpath
  end

  def caveats
    <<~EOS
      Run menzil to start the API on 127.0.0.1:8090. First startup downloads geolocation data.
      Serve #{pkgshare}/web and proxy the API as shown in #{pkgshare}/nginx.conf.example.
      Configure MENZIL_TRUSTED_PROXIES explicitly when using a reverse proxy.
      Follow the mtr caveats for packet permissions before running traces.
    EOS
  end

  test do
    assert_path_exists pkgshare/"web/index.html"
    cd libexec do
      python = Formula["python@3.14"].opt_bin/"python3.14"
      assert_equal version.to_s, shell_output("#{python} -B -c 'import menzil; print(menzil.VERSION)'").strip
    end
  end
end
