"""Create empty stand-ins for bundled assets missing from a plain checkout.

The Quran text, tafsir, fonts and other data assets are not in this repository
(they are gitignored and added at release time). `flutter test` still has to
build the asset bundle, which fails when an asset listed by name in
pubspec.yaml does not exist. CI runs this script first: every missing file
listed under `assets:` or a font `asset:` becomes an empty file, and every
missing listed folder is created. Tests that need the real data are tagged
`data` and excluded in CI.

A stub exists but is empty, so a test that skips when an asset file is
missing (`existsSync()`) would run against the stub and fail; tag such tests
`data` instead.

It only runs on CI (the CI environment variable is set there), so a local or
release checkout never ends up with empty data files. Never commit the files
this creates. Run from the repository root:

    python3 tools/ci_stub_assets.py
"""

import os

import pathlib
import re
import sys


def declared_assets(pubspec: str) -> list[str]:
    paths = []
    in_assets = False
    for line in pubspec.splitlines():
        if re.match(r"^  assets:\s*$", line):
            in_assets = True
            continue
        if in_assets:
            entry = re.match(r"^    - (\S.*?)\s*$", line)
            if entry:
                paths.append(entry.group(1))
                continue
            if line.strip() and not line.lstrip().startswith("#"):
                in_assets = False
        font = re.match(r"^\s+- asset: (\S.*?)\s*$", line)
        if font:
            paths.append(font.group(1))
    return paths


def main() -> int:
    if os.environ.get("CI") != "true":
        print("ci_stub_assets: refusing to run outside CI (CI=true not set)",
              file=sys.stderr)
        return 1
    root = pathlib.Path.cwd()
    pubspec = (root / "pubspec.yaml").read_text(encoding="utf-8")
    created = []
    for path in dict.fromkeys(declared_assets(pubspec)):
        target = root / path
        if path.endswith("/"):
            if not target.is_dir():
                target.mkdir(parents=True)
                created.append(path)
        elif not target.exists():
            target.parent.mkdir(parents=True, exist_ok=True)
            target.touch()
            created.append(path)
    for path in created:
        print(f"stub: {path}")
    print(f"{len(created)} missing assets stubbed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
