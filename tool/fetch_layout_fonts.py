#!/usr/bin/env python3
"""Fetch the pinned Android fallback fonts used by the headless UI audit."""

import argparse
import base64
import hashlib
import json
from pathlib import Path
import sys
import time
import urllib.error
import urllib.request


def digest(data):
    return hashlib.sha256(data).hexdigest()


def prepare(directory, verify_only=False):
    manifest = json.loads(Path(__file__).with_name("layout_fonts.json").read_text())
    directory.mkdir(parents=True, exist_ok=True)
    downloaded = 0
    for entry in manifest["files"]:
        target = directory / entry["file"]
        if target.is_file() and digest(target.read_bytes()) == entry["sha256"]:
            continue
        if verify_only:
            raise ValueError(f"Missing or incorrect font fixture: {target}")
        url = (
            f'{manifest["repository"]}/+/{manifest["revision"]}/'
            f'{entry["source"]}?format=TEXT'
        )
        print(f'Downloading {entry["file"]}', flush=True)
        for attempt in range(3):
            try:
                with urllib.request.urlopen(url, timeout=60) as response:
                    data = base64.b64decode(response.read())
                break
            except (urllib.error.URLError, TimeoutError):
                if attempt == 2:
                    raise
                time.sleep(attempt + 1)
        if digest(data) != entry["sha256"]:
            raise ValueError(f'Checksum mismatch: {entry["file"]}')
        # Preserve an existing fixture if a download fails or is interrupted.
        temporary = target.with_suffix(target.suffix + ".download")
        temporary.write_bytes(data)
        temporary.replace(target)
        downloaded += 1
    print(f'Verified {len(manifest["files"])} font/license fixtures ({downloaded} downloaded).')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", nargs="?", type=Path, default=Path("build/layout-fonts"))
    parser.add_argument("--verify-only", action="store_true", help="Fail for missing or corrupt fixtures; stay offline.")
    args = parser.parse_args()
    try:
        prepare(args.directory, args.verify_only)
    except (OSError, ValueError) as error:
        print(f"Font setup failed: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
