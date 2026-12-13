# mhmtkcn/homebrew-tap

Homebrew formulas for Mehmet Akcin's small network servers.

| Formula | What it is | Platforms |
|---|---|---|
| [`ferman`](https://github.com/mhmtkcn/ferman-dns) | Ferman DNS, an authoritative-only DNS server | macOS, Linux |
| [`peyk`](https://github.com/mhmtkcn/peyk-dns) | Peyk DNS, a recursive-only DNS resolver | macOS, Linux |
| [`zamantp`](https://github.com/mhmtkcn/zamantp) | Zamantp, an NTP server | Linux |
| [`sancak`](https://github.com/mhmtkcn/sancak) | Sancak, an announce-only BGP speaker for anycast | Linux |

> **Before production use.** Use these formulas and the software they
> install at your own risk. We recommend testing each release in a staging
> environment that mirrors production. In particular, test installation,
> upgrades and rollback for each formula you plan to use.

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

## Release synchronization and validation

The synchronization workflow checks the four upstream repositories daily
at 08:17 UTC, or on demand through Actions → synchronize releases.
It proposes updates as pull requests; it never pushes to `main`.

The updater reads published stable releases and their SHA-256 asset
digests from the GitHub Releases API. It rejects downgrades, missing
platform assets, unexpected URLs and digest changes without a version
change. No formula files are edited until all four releases have been
validated.

Run locally from the tap checkout:

```sh
python3 -m unittest discover -s tests -v
python3 scripts/sync_formulas.py
```

The validation workflow installs and runs each applicable formula's
version test on hosted Linux and macOS runners. The formula SHA-256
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

The formulas are BSD 3-Clause, like the software they install.
