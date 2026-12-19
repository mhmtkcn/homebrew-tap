# mhmtkcn/homebrew-tap

Homebrew formulas for Mehmet Akcin's network and system tools.

| Formula | What it is | Platforms |
|---|---|---|
| [`ferman`](https://github.com/mhmtkcn/ferman-dns) | Ferman DNS, an authoritative-only DNS server | macOS, Linux |
| [`peyk`](https://github.com/mhmtkcn/peyk-dns) | Peyk DNS, a recursive-only DNS resolver | macOS, Linux |
| [`zamantp`](https://github.com/mhmtkcn/zamantp) | Zamantp, an NTP server | Linux |
| [`sancak`](https://github.com/mhmtkcn/sancak) | Sancak, an announce-only BGP speaker for anycast | Linux |
| [`derbent`](https://github.com/mhmtkcn/derbent) | BGP routing diagnostics web server | macOS, Linux |
| [`pq`](https://github.com/mhmtkcn/pq) | Post-quantum readiness CLI and web server | macOS, Linux |
| [`menzil`](https://github.com/mhmtkcn/menzil) | Visual traceroute server and map | macOS, Linux |
| [`hekim`](https://github.com/mhmtkcn/hekim) | Linux security update reporting | Linux |
| [`kalkan`](https://github.com/mhmtkcn/kalkan) | Host configuration audit and hardening | Linux |
| [`nabiz`](https://github.com/mhmtkcn/nabiz) | Linux health watchdog | Linux |

> **Before production use.** Use these formulas and the software they
> install at your own risk. We recommend testing each release in a staging
> environment that mirrors production. In particular, test installation,
> upgrades and rollback for each formula you plan to use.

## Install

    brew install mhmtkcn/tap/ferman
    brew install mhmtkcn/tap/peyk
    brew install mhmtkcn/tap/zamantp
    brew install mhmtkcn/tap/sancak
    brew install mhmtkcn/tap/derbent
    brew install mhmtkcn/tap/pq
    brew install mhmtkcn/tap/menzil
    brew install mhmtkcn/tap/hekim
    brew install mhmtkcn/tap/kalkan
    brew install mhmtkcn/tap/nabiz

Choose the formula for your platform. Installation does not start services
or enable remediation. Read each project's documentation before deployment.

- Derbent listens on `127.0.0.1:8080` by default. Use `pq version` to check PQ.
- Menzil runs the API on `127.0.0.1:8090` and downloads geolocation data on
  first start. Serve the files in `$(brew --prefix)/share/menzil/web` using
  the adjacent nginx example as a guide. Set MENZIL_TRUSTED_PROXIES explicitly
  for the reverse proxy. Check `brew info mtr` for permissions.
- Hekim, Kalkan and Nabiz install command-line tools only. Nabiz includes
  a sample configuration under `$(brew --prefix)/share/nabiz`.

The DNS and NTP
servers listen on privileged ports (53 and 123), and Sancak needs
CAP_NET_ADMIN for default routes, so run them with `sudo` or from a service
manager. On Linux servers the `.deb` and `.rpm` packages on each project's
releases page are usually the better fit: they include a hardened systemd
unit.

## Release synchronization and validation

The synchronization workflow checks Ferman, Peyk, Sancak, Zamantp and Hekim daily
at 08:17 UTC, or on demand through Actions → synchronize releases.
It proposes updates as pull requests; it never pushes to `main`.

The updater reads published stable releases and their SHA-256 asset
digests from the GitHub Releases API. It rejects downgrades, missing
platform assets, unexpected URLs and digest changes without a version
change. No formula files are edited until all five releases have been
validated.

Menzil uses a manually pinned stable release archive or a security-patched maintenance commit. Derbent, PQ, Kalkan and
Nabiz build from specific upstream commits. Their snapshot versions include
the commit date and can differ from the version printed by the program.
To update these five formulas, review the new tag or commit, update the
archive URL and SHA-256, adjust version metadata and tests, then run validation.

Run locally from the tap checkout:

```sh
python3 -m unittest discover -s tests -v
python3 scripts/sync_formulas.py
```

The validation workflow installs and runs each applicable formula's
smoke test on hosted Linux and macOS runners. The formula SHA-256
checksums verify the bytes Homebrew downloads. All supported platform
digests are checked during synchronization; execution testing covers
the available runner architectures. Release provenance verification is
a separate assurance step.

Automatic PR creation requires the repository setting allowing GitHub
Actions to create pull requests. Workflows triggered by an automation
token may require approval before the package validation jobs run.
Review those results before merging; no personal access token is needed.
If an update PR is already open, synchronization leaves it intact.

## Standards context

This tap is packaging metadata, not an IETF protocol implementation.
Download transport is based on HTTP semantics
([RFC 9110](https://www.rfc-editor.org/info/rfc9110)); SHA-256 is described
in [RFC 6234](https://www.rfc-editor.org/info/rfc6234). The network
protocol standards for each application are documented in its own
repository.

## License

The formulas are BSD 3-Clause. Each formula lists its upstream software license.

## Project information

Browse [Mehmet Akcin's open-source tools](https://mehmet.akcin.net/tools/) for project descriptions and documentation.
