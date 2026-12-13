"""Offline regression tests for release synchronization."""
from pathlib import Path
import re
import unittest

from scripts.sync_formulas import FORMULAS, update_formula


ROOT = Path(__file__).resolve().parents[1]


def fixture(name, version, digest="a" * 64):
    repo, platforms = FORMULAS[name]
    filenames = [f"hekim-{platform}" if name == "hekim" else f"{name}_{version}_{platform}.tar.gz"
                 for platform in platforms]
    return {"tag_name": "v" + version, "draft": False, "prerelease": False,
            "assets": [
                {"name": filename,
                 "browser_download_url":
                     f"https://github.com/mhmtkcn/{repo}/releases/download/v{version}/{filename}",
                 "digest": "sha256:" + digest}
                for filename in filenames]}


class FormulaUpdateTest(unittest.TestCase):
    def formula(self, name):
        return (ROOT / "Formula" / f"{name}.rb").read_text(encoding="utf-8")

    def test_new_versions_update_every_platform(self):
        for name, (_, platforms) in FORMULAS.items():
            with self.subTest(name=name):
                text = update_formula(name, self.formula(name), fixture(name, "99.0.0"))
                self.assertIn('version "99.0.0"', text)
                self.assertEqual(text.count('sha256 "' + "a" * 64 + '"'), len(platforms))
                self.assertIn('test do', text)

    def test_current_release_is_unchanged(self):
        for name in FORMULAS:
            with self.subTest(name=name):
                text = self.formula(name)
                version = re.search(r'version "([^"]+)"', text).group(1)
                release = fixture(name, version)
                hashes = re.findall(r'sha256 "([0-9a-f]{64})"', text)
                self.assertEqual(len(hashes), len(release["assets"]))
                for asset, digest in zip(release["assets"], hashes):
                    asset["digest"] = "sha256:" + digest
                self.assertEqual(update_formula(name, text, release), text)

    def test_refuses_downgrade_and_prerelease(self):
        with self.assertRaisesRegex(ValueError, "downgrade"):
            update_formula("ferman", self.formula("ferman"), fixture("ferman", "0.0.0"))
        release = fixture("ferman", "99.0.0")
        release["prerelease"] = True
        with self.assertRaisesRegex(ValueError, "stable"):
            update_formula("ferman", self.formula("ferman"), release)

    def test_refuses_missing_assets_and_digests(self):
        release = fixture("peyk", "99.0.0")
        release["assets"].pop()
        with self.assertRaisesRegex(ValueError, "exactly one asset"):
            update_formula("peyk", self.formula("peyk"), release)
        release = fixture("peyk", "99.0.0")
        release["assets"][0]["digest"] = None
        with self.assertRaisesRegex(ValueError, "invalid SHA-256"):
            update_formula("peyk", self.formula("peyk"), release)

    def test_refuses_unexpected_url(self):
        release = fixture("sancak", "99.0.0")
        release["assets"][0]["browser_download_url"] = "https://example.test/file"
        with self.assertRaisesRegex(ValueError, "unexpected download URL"):
            update_formula("sancak", self.formula("sancak"), release)

    def test_refuses_republished_asset(self):
        text = self.formula("zamantp")
        version = re.search(r'version "([^"]+)"', text).group(1)
        with self.assertRaisesRegex(ValueError, "digest changed"):
            update_formula("zamantp", text, fixture("zamantp", version))


if __name__ == "__main__":
    unittest.main()
