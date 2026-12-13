class Menzil < Formula
  desc "Visual traceroute server and map interface"
  homepage "https://github.com/mhmtkcn/menzil"
  url "https://github.com/mhmtkcn/menzil/archive/refs/tags/v1.3.0.tar.gz"
  sha256 "f3a0784700cfff5f930cc80ef7d7e8e9643225e230a5bf0fe38fc58effaf7895"
  license "BSD-3-Clause"

  depends_on "mtr"
  depends_on "python@3.14"

  def install
    libexec.install "menzil.py", "geo.py", "mmdb.py", "cities.py", "cables.py"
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
