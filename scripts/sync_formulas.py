#!/usr/bin/env python3
"""Synchronize formula versions with published GitHub release asset digests."""
import argparse
import json
import os
from pathlib import Path
import re
import sys
from urllib.request import Request, urlopen


OWNER = "mhmtkcn"
FORMULAS = {
    "hekim": ("hekim", ("linux-arm64", "linux-amd64")),
    "ferman": ("ferman-dns", ("darwin_arm64", "darwin_amd64", "linux_arm64", "linux_amd64")),
    "peyk": ("peyk-dns", ("darwin_arm64", "darwin_amd64", "linux_arm64", "linux_amd64")),
    "sancak": ("sancak", ("linux_arm64", "linux_amd64")),
    "zamantp": ("zamantp", ("linux_arm64", "linux_amd64")),
}
VERSION = re.compile(r"(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)")
VERSION_LINE = re.compile(r'^  version "([^"]+)"$', re.MULTILINE)
DIGEST = re.compile(r"sha256:([0-9a-f]{64})")


def version_tuple(value):
    if not VERSION.fullmatch(value):
        raise ValueError(f"unsupported version: {value!r}")
    return tuple(map(int, value.split(".")))


def latest_release(repo):
    """Read release metadata from the fixed upstream repository."""
    headers = {"Accept": "application/vnd.github+json", "User-Agent": "mhmtkcn-homebrew-tap"}
    token = os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = "Bearer " + token
    request = Request(f"https://api.github.com/repos/{OWNER}/{repo}/releases/latest",
                      headers=headers)
    with urlopen(request, timeout=30) as response:
        return json.load(response)


def update_formula(name, text, release):
    repo, platforms = FORMULAS[name]
    version_matches = list(VERSION_LINE.finditer(text))
    if len(version_matches) != 1:
        raise ValueError(f"{name}: expected exactly one version")
    old = version_matches[0].group(1)
    old_version = version_tuple(old)
    tag = release.get("tag_name", "")
    if release.get("draft") or release.get("prerelease") or not tag.startswith("v"):
        raise ValueError(f"{name}: expected a published stable v-prefixed release")
    new = tag[1:]
    new_version = version_tuple(new)
    if new_version < old_version:
        raise ValueError(f"{name}: refusing downgrade {old} -> {new}")

    updated = text
    for platform in platforms:
        if name == "hekim":
            filename = f"hekim-{platform}"
            template = filename
            options = ", using: :nounzip"
        else:
            filename = f"{name}_{new}_{platform}.tar.gz"
            template = f"{name}_#{{version}}_{platform}.tar.gz"
            options = ""
        assets = [a for a in release.get("assets", []) if a.get("name") == filename]
        if len(assets) != 1:
            raise ValueError(f"{name}: expected exactly one asset {filename}")
        asset = assets[0]
        expected = f"https://github.com/{OWNER}/{repo}/releases/download/{tag}/{filename}"
        if asset.get("browser_download_url") != expected:
            raise ValueError(f"{name}: unexpected download URL for {filename}")
        digest = DIGEST.fullmatch(asset.get("digest") or "")
        if not digest:
            raise ValueError(f"{name}: missing or invalid SHA-256 digest for {filename}")

        template = f'https://github.com/{OWNER}/{repo}/releases/download/v#{{version}}/{template}'
        pattern = re.compile(r'(^\s+url "' + re.escape(template + '"' + options) + r'\n\s+sha256 ")([0-9a-f]{64})(")$', re.MULTILINE)
        matches = list(pattern.finditer(updated))
        if len(matches) != 1:
            raise ValueError(f"{name}: expected exactly one formula asset for {platform}")
        if new_version == old_version and matches[0].group(2) != digest.group(1):
            raise ValueError(f"{name}: published digest changed without a version change")
        updated = pattern.sub(lambda m: m.group(1) + digest.group(1) + m.group(3), updated)

    return VERSION_LINE.sub(f'  version "{new}"', updated)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    args = parser.parse_args()
    pending = {}
    for name, (repo, _) in FORMULAS.items():
        path = args.root / "Formula" / f"{name}.rb"
        original = path.read_text(encoding="utf-8")
        updated = update_formula(name, original, latest_release(repo))
        if updated != original:
            pending[path] = updated
    # Validate every release before changing any file.
    for path, content in pending.items():
        path.write_text(content, encoding="utf-8")
        print(f"Updated {path.name}")
    if not pending:
        print("All formulas already match their latest published releases.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError) as error:
        print(f"Formula synchronization failed: {error}", file=sys.stderr)
        sys.exit(1)
