"""Pin stable to GitHub's latest release and beta to Morse's published appcast."""
import argparse
import json
from pathlib import Path
import re
import subprocess
import xml.etree.ElementTree as ET

REPO = "minor-inventions/morse-releases"
DOWNLOAD = f"https://github.com/{REPO}/releases/download/"
CASKS = Path(__file__).resolve().parents[1] / "Casks"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
BETA = VERSION + r"-beta\.[0-9]+"


def api(path):
    return subprocess.check_output(["gh", "api", f"repos/{REPO}/{path}",
                                    "-H", "Accept: application/vnd.github.raw+json"])


def latest(beta, fetch=api):
    if not beta:
        return json.loads(fetch("releases/latest"))
    # Publication can roll back a prerelease if advancing the feed fails.
    feed = ET.fromstring(fetch("contents/beta/appcast.xml?ref=main"))
    item = feed.find("./channel/item/enclosure")
    url = item.get("url", "") if item is not None else ""
    match = re.fullmatch(re.escape(DOWNLOAD) + rf"(v{BETA})/Morse\.dmg", url)
    if not match:
        raise ValueError("Unexpected beta feed URL")
    release = json.loads(fetch("releases/tags/" + match[1]))
    if release["tag_name"] != match[1]:
        raise ValueError("Release does not match beta feed")
    return release


def pin(source, release, beta):
    pattern = BETA if beta else VERSION
    tag = release["tag_name"]
    if (not re.fullmatch("v" + pattern, tag) or release["draft"] is not False
            or release["prerelease"] is not beta):
        raise ValueError("Unexpected release channel or tag")
    assets = [a for a in release["assets"] if a["name"] == "Morse.dmg"]
    if len(assets) != 1 or assets[0]["browser_download_url"] != DOWNLOAD + tag + "/Morse.dmg":
        raise ValueError("Expected one versioned Morse.dmg")
    digest = assets[0].get("digest") or ""
    if not re.fullmatch(r"sha256:[a-f0-9]{64}", digest):
        raise ValueError("Missing or invalid SHA-256")
    pins = re.findall(rf'^  version "({pattern})"\n  sha256 "([a-f0-9]{{64}})"$', source, re.M)
    if len(pins) != 1 or source.count('  url "' + DOWNLOAD + 'v#{version}/Morse.dmg"') != 1:
        raise ValueError("Unexpected cask format or download URL")
    current, checksum = pins[0]
    version, new_checksum = tag[1:], digest[7:]
    old = tuple(map(int, re.findall(r"\d+", current)))
    new = tuple(map(int, re.findall(r"\d+", version)))
    if new < old or (beta and new != old and new[-1] <= old[-1]):
        raise ValueError("Refusing to downgrade Morse")
    if old == new and (checksum != new_checksum or current != version):
        raise ValueError("Release changed without a new version")
    return source.replace(f'version "{current}"', f'version "{version}"').replace(checksum, new_checksum)


def sync(beta, check, directory=CASKS, fetch=api):
    path = directory / ("morse@beta.rb" if beta else "morse.rb")
    source = path.read_text()
    release = latest(beta, fetch)
    updated = pin(source, release, beta)
    print(path.name, release["tag_name"], end=" ")
    if source == updated:
        print("current")
    elif check:
        raise SystemExit("stale")
    else:
        path.write_text(updated)
        print("updated")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    parser.add_argument("channel", choices=["stable", "beta"])
    args = parser.parse_args()
    sync(args.channel == "beta", args.check)
