# mhmtkcn/homebrew-tap

Homebrew formulas for Mehmet Akcin's small network servers.

| Formula | What it is | Platforms |
|---|---|---|
| [`ferman`](https://github.com/mhmtkcn/ferman-dns) | Ferman DNS, an authoritative-only DNS server | macOS, Linux |
| [`peyk`](https://github.com/mhmtkcn/peyk-dns) | Peyk DNS, a recursive-only DNS resolver | macOS, Linux |
| [`zamantp`](https://github.com/mhmtkcn/zamantp) | Zamantp, an NTP server | Linux |
| [`sancak`](https://github.com/mhmtkcn/sancak) | Sancak, an announce-only BGP speaker for anycast | Linux |

## Install

    brew install mhmtkcn/tap/ferman
    brew install mhmtkcn/tap/peyk
    brew install mhmtkcn/tap/zamantp
    brew install mhmtkcn/tap/sancak

Each formula installs the release binary and its man page. The DNS and NTP
servers listen on privileged ports (53 and 123), and Sancak needs
CAP_NET_ADMIN for default routes, so run them with `sudo` or from a service
manager. On Linux servers the `.deb` and `.rpm` packages on each project's
releases page are usually the better fit: they include a hardened systemd
unit.

## License

The formulas are BSD 3-Clause, like the software they install.
