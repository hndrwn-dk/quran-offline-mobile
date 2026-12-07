#!/usr/bin/env python3
"""Fetch the IndoPak Quran text (Quran.com API v4) into app JSON.

Writes assets/quran/indopak/s001.json .. s114.json and manifest.json.
Schema: JSON array of {s, a, ip}; ip is `text_indopak_nastaleeq` as served,
with surrounding whitespace and the trailing ayah-end circle (a private-use
glyph of the IndoPak font) removed. Nothing else is rewritten.

The Uthmani files (assets/quran/s###.json) are not touched, so they stay
byte-identical; the importer reads these files into `verses.arabic_indopak`.

Usage:
  python tools/generate_indopak_json.py
  python tools/generate_indopak_json.py --out-dir assets/quran/indopak
"""

from __future__ import annotations

import argparse
import json
import sys
import time
import urllib.error
import urllib.parse
import unicodedata
import urllib.request
from datetime import datetime, timezone
from pathlib import Path

FIELD = "text_indopak_nastaleeq"
BASE_URL = "https://api.quran.com/api/v4/quran/verses/indopak_nastaleeq"
MANIFEST_VERSION = "ip2-quran.com-text_indopak_nastaleeq-no-end-marker-joined-pause"
PUA_START, PUA_END = 0xE000, 0xF8FF
# The small ring printed beside the ayah-end circle. Mid-word it is the
# "silent letter" sign, so it is only dropped at the very end of an ayah.
END_RING = "۟"
USER_AGENT = "quran-offline-mobile-generate-indopak-json/1.0"
MAX_RETRIES = 8
EXPECTED_AYAHS = (
    7, 286, 200, 176, 120, 165, 206, 75, 129, 109, 123, 111, 43, 52, 99,
    128, 111, 110, 98, 135, 112, 78, 118, 64, 77, 227, 93, 88, 69, 60, 34,
    30, 73, 54, 45, 83, 182, 88, 75, 85, 54, 53, 89, 59, 37, 35, 38, 29,
    18, 45, 60, 49, 62, 55, 78, 96, 29, 22, 24, 13, 14, 11, 11, 18, 12,
    12, 30, 52, 52, 44, 28, 28, 20, 56, 40, 31, 50, 40, 46, 42, 29, 19,
    36, 25, 22, 17, 19, 26, 30, 20, 15, 21, 11, 8, 8, 19, 5, 8, 8, 11, 11,
    8, 3, 9, 5, 4, 7, 3, 6, 3, 5, 4, 5, 6,
)


def fetch_json(url: str) -> dict:
    req = urllib.request.Request(
        url, headers={"Accept": "application/json", "User-Agent": USER_AGENT}
    )
    delay = 1.0
    last_err: Exception | None = None
    for attempt in range(1, MAX_RETRIES + 1):
        try:
            with urllib.request.urlopen(req, timeout=90) as resp:
                return json.load(resp)
        except urllib.error.HTTPError as err:
            last_err = err
            if err.code in (429, 500, 502, 503, 504) and attempt < MAX_RETRIES:
                time.sleep(delay)
                delay = min(delay * 2, 60)
                continue
            raise
        except (urllib.error.URLError, TimeoutError, OSError) as err:
            last_err = err
            if attempt < MAX_RETRIES:
                time.sleep(delay)
                delay = min(delay * 2, 60)
                continue
            raise
    raise RuntimeError(f"fetch failed: {last_err}")


def map_verse(api_verse: dict, chapter: int) -> dict:
    key = api_verse.get("verse_key") or ""
    s_str, _, a_str = key.partition(":")
    if not a_str or int(s_str) != chapter:
        raise ValueError(f"bad verse_key {key!r} in chapter {chapter}")
    text = api_verse.get(FIELD)
    if not isinstance(text, str) or not text.strip():
        raise ValueError(f"missing {FIELD} for {key}")
    return {"s": chapter, "a": int(a_str), "ip": strip_end_marker(text)}


def strip_end_marker(text: str) -> str:
    """Drop the font's ayah-end circle (private-use glyph) at the end.

    The Reader and Juz cards number each ayah already, and the circle's own
    numbering differs in Al-Fatiha (the bismillah is not counted there).
    Private-use marks inside the ayah are kept: the IndoPak font draws them.
    """
    out = text.strip()
    while out and PUA_START <= ord(out[-1]) <= PUA_END:
        out = out[:-1].rstrip()
    return join_end_pause(out)


def is_mark(ch: str) -> bool:
    """A combining mark, or the small waw/yeh signs (U+06E5, U+06E6)."""
    return unicodedata.category(ch) == "Mn" or ch in "ۥۦ"


def join_end_pause(text: str) -> str:
    """Attach the ayah-end pause marks to the last word.

    In print they sit on the ayah-end circle. With the circle gone they
    would hang after a space, away from the last word, so the space and the
    ring before them are dropped and the marks (such as the jim or la pause
    signs) sit on the last letter, as in the Uthmani text.
    """
    i = len(text)
    while i and is_mark(text[i - 1]):
        i -= 1
    if i == len(text) or i == 0 or text[i - 1] != " ":
        return text
    marks = text[i:].replace(END_RING, "", 1) if text[i:].startswith(END_RING) else text[i:]
    return text[: i - 1].rstrip() + marks


def fetch_chapter(chapter: int) -> list[dict]:
    query = urllib.parse.urlencode({"chapter_number": chapter})
    payload = fetch_json(f"{BASE_URL}?{query}")
    verses = [map_verse(v, chapter) for v in payload.get("verses") or []]
    verses.sort(key=lambda v: v["a"])
    expected = EXPECTED_AYAHS[chapter - 1]
    if [v["a"] for v in verses] != list(range(1, expected + 1)):
        raise SystemExit(f"surah {chapter}: ayahs are not 1..{expected}")
    return verses


def write_json(path: Path, data: object) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    text = json.dumps(data, ensure_ascii=False, indent=2)
    # LF on every OS: the release data must be byte-identical on Windows and CI.
    with path.open("w", encoding="utf-8", newline="\n") as fh:
        fh.write(text + "\n")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--out-dir", default="assets/quran/indopak")
    args = parser.parse_args()
    out_dir = Path(args.out_dir)

    total = 0
    for chapter in range(1, 115):
        print(f"Fetching IndoPak surah {chapter:03d} ...", flush=True)
        verses = fetch_chapter(chapter)
        write_json(out_dir / f"s{chapter:03d}.json", verses)
        total += len(verses)
        time.sleep(0.15)
    if total != 6236:
        raise SystemExit(f"expected 6236 verses, got {total}")

    write_json(
        out_dir / "manifest.json",
        {
            "version": MANIFEST_VERSION,
            "source": "Quran Foundation / Quran.com API v4",
            "endpoint": f"{BASE_URL}?chapter_number={{n}}",
            "field": FIELD,
            "fetchedAtUtc": datetime.now(timezone.utc).strftime("%Y-%m-%d"),
            "surahCount": 114,
            "ayahTotal": total,
            "files": 114,
        },
    )
    print(f"Wrote {total} ayahs to {out_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
