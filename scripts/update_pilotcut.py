#!/usr/bin/env python3
"""Update Casks/pilotcut.rb to the newest release in the PilotCut Sparkle feed."""
import hashlib
import re
import sys
import urllib.request
import xml.etree.ElementTree as ET
from pathlib import Path

FEED = "https://downloads.pilotcut.com/mac-releases/appcast.xml"
ZIP = "https://downloads.pilotcut.com/mac-releases/PilotCut-{build}.zip"
NS = "{http://www.andymatuschak.org/xml-namespaces/sparkle}"
CASK = Path(__file__).resolve().parent.parent / "Casks" / "pilotcut.rb"


def fetch(url):
    request = urllib.request.Request(url, headers={"User-Agent": "homebrew-tap-updater"})
    return urllib.request.urlopen(request, timeout=60)


def latest_release(feed):
    """Return (version, build, length) of the highest stable build."""
    releases = []
    for item in ET.fromstring(feed).iter("item"):
        if item.find(f"{NS}channel") is not None:
            continue  # Sparkle channels are pre-releases.
        version = item.findtext(f"{NS}shortVersionString", "").strip()
        build = item.findtext(f"{NS}version", "").strip()
        enclosure = item.find("enclosure")
        if not re.fullmatch(r"\d+(\.\d+)+", version) or not build.isdigit() or enclosure is None:
            sys.exit(f"unexpected feed item: version={version!r} build={build!r}")
        if enclosure.get("url") != ZIP.format(build=build):
            sys.exit(f"the download URL pattern changed: {enclosure.get('url')}")
        releases.append((int(build), version, int(enclosure.get("length"))))
    if not releases:
        sys.exit("the feed has no stable release")
    build, version, length = max(releases)
    return version, build, length


def main():
    with fetch(FEED) as response:
        version, build, length = latest_release(response.read())
    cask = CASK.read_text()
    current = re.search(r'^  version "[^",]+,(\d+)"$', cask, re.M)
    if not current:
        sys.exit("no version line in the cask")
    if build <= int(current[1]):
        print(f"up to date: build {current[1]}")
        return

    digest, size = hashlib.sha256(), 0
    with fetch(ZIP.format(build=build)) as response:
        while chunk := response.read(1 << 20):
            digest.update(chunk)
            size += len(chunk)
    if size != length:
        sys.exit(f"the download is {size} bytes, the feed says {length}")

    cask, versions = re.subn(r'^  version ".*"$', f'  version "{version},{build}"', cask, flags=re.M)
    cask, hashes = re.subn(r'^  sha256 ".*"$', f'  sha256 "{digest.hexdigest()}"', cask, flags=re.M)
    if (versions, hashes) != (1, 1):
        sys.exit("expected one version line and one sha256 line in the cask")
    CASK.write_text(cask)
    print(f"updated to {version} (build {build})")


if __name__ == "__main__":
    main()
