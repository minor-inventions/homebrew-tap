import json
from pathlib import Path
import tempfile
import unittest

from update import CASKS, DOWNLOAD, latest, pin, sync


def release(tag, beta=True):
    asset = dict(name="Morse.dmg", digest="sha256:" + "b" * 64,
                 browser_download_url=DOWNLOAD + tag + "/Morse.dmg")
    return dict(tag_name=tag, prerelease=beta, draft=False, assets=[asset])


def source(beta=True):
    cask = (CASKS / ("morse@beta.rb" if beta else "morse.rb")).read_text()
    lines = cask.splitlines()
    lines[1] = '  version "0.4.0-beta.99"' if beta else '  version "0.3.9"'
    lines[2] = '  sha256 "' + 'a' * 64 + '"'
    return "\n".join(lines) + "\n"


class Updates(unittest.TestCase):
    def test_numeric_updates_and_idempotence(self):
        for beta, tag in [(True, "v0.4.0-beta.100"), (False, "v0.3.10")]:
            data = release(tag, beta)
            updated = pin(source(beta), data, beta)
            self.assertIn(tag[1:], updated)
            self.assertIn("b" * 64, updated)
            self.assertEqual(updated, pin(updated, data, beta))

    def test_stale_check_is_read_only(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "morse.rb"
            path.write_text(source(False))
            fetch = {"releases/latest": json.dumps(release("v0.4.0", False))}.__getitem__
            with self.assertRaisesRegex(SystemExit, "stale"):
                sync(False, True, path.parent, fetch)
            self.assertEqual(source(False), path.read_text())
            sync(False, False, path.parent, fetch)
            sync(False, True, path.parent, fetch)

    def test_beta_follows_feed(self):
        tag = "v0.4.0-beta.100"
        url = DOWNLOAD + tag + "/Morse.dmg"
        feed = f'<rss><channel><item><enclosure url="{url}"/></item></channel></rss>'
        data = {"contents/beta/appcast.xml?ref=main": feed, "releases/tags/" + tag: json.dumps(release(tag))}
        self.assertEqual(latest(True, data.__getitem__), release(tag))
        data["releases/tags/" + tag] = json.dumps(release("v0.4.0-beta.101"))
        with self.assertRaises(ValueError):
            latest(True, data.__getitem__)
        with self.assertRaises(ValueError):
            latest(True, lambda _: feed.replace("github.com", "example.org"))

    def test_reject_wrong_channel_draft_and_rollback(self):
        for data in [release("v0.4.0", False), release("v0.4.0-beta.100", False),
                     release("v0.4.0-beta.98"), release("v0.4.0-beta.99"),
                     release("v0.5.0-beta.98"), dict(release("v0.4.0-beta.100"), draft=True)]:
            with self.subTest(data=data), self.assertRaises(ValueError):
                pin(source(), data, True)
        for data in [release("v0.4.0-beta.100"), release("v0.3.8", False)]:
            with self.assertRaises(ValueError):
                pin(source(False), data, False)

    def test_reject_bad_assets(self):
        data = release("v0.4.0-beta.100")
        asset, = data["assets"]
        for assets in [[], [asset, asset], [dict(asset, digest=None)], [dict(asset, digest="sha256:bad")],
                       [dict(asset, browser_download_url="https://example.org/Morse.dmg")]]:
            with self.assertRaises(ValueError):
                pin(source(), dict(data, assets=assets), True)
