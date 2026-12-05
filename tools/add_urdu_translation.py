#!/usr/bin/env python3
"""Add the Urdu translation (Quran.com resource 54, Junagarhi) as tr.ur.

Unlike generate_quran_json.py, this does not re-fetch the Arabic text or the
other translations: it reads the existing s001.json .. s114.json, adds tr.ur
to every ayah and checks that nothing else changed. Use it to extend the
shipped data without picking up upstream edits to en/id/zh/ja.

Usage:
  python tools/add_urdu_translation.py
  python tools/add_urdu_translation.py --dir assets/quran
"""

from __future__ import annotations

import argparse
import copy
import json
import sys
import time
import urllib.parse
from datetime import datetime, timezone
from pathlib import Path

from generate_quran_json import (
    BASE_URL,
    EXPECTED_AYAHS,
    MANIFEST_VERSION,
    PER_PAGE,
    TRANSLATION_IDS,
    TRANSLATION_META,
    fetch_json,
    is_foldable_presentation_form,
    normalize_urdu,
    write_json,
)

UR_RESOURCE_ID = 54


def fetch_urdu_chapter(chapter: int) -> dict[int, str]:
    """Return {ayah: text} for one surah."""
    out: dict[int, str] = {}
    page = 1
    while True:
        params = urllib.parse.urlencode(
            {
                "language": "ur",
                "words": "false",
                "translations": str(UR_RESOURCE_ID),
                "fields": "verse_key",
                "per_page": PER_PAGE,
                "page": page,
            }
        )
        payload = fetch_json(f"{BASE_URL.format(chapter=chapter)}?{params}")
        for verse in payload.get("verses") or []:
            surah, ayah = (int(x) for x in str(verse["verse_key"]).split(":"))
            if surah != chapter:
                raise ValueError(f"surah {chapter}: got verse {verse['verse_key']}")
            texts = [
                t.get("text")
                for t in verse.get("translations") or []
                if t.get("resource_id") == UR_RESOURCE_ID
            ]
            if len(texts) != 1 or not isinstance(texts[0], str):
                raise ValueError(f"{verse['verse_key']}: no Urdu text")
            out[ayah] = normalize_urdu(texts[0])
        next_page = (payload.get("pagination") or {}).get("next_page")
        if not next_page:
            return out
        page = int(next_page)
        time.sleep(0.2)


def has_presentation_forms(text: str) -> bool:
    return any(is_foldable_presentation_form(ch) for ch in text)


def add_urdu(verses: list[dict], urdu: dict[int, str]) -> list[dict]:
    """Return a copy of verses with tr.ur set; other fields are untouched."""
    out = copy.deepcopy(verses)
    for verse in out:
        text = urdu.get(verse["a"])
        if not text:
            raise ValueError(f"{verse['s']}:{verse['a']}: empty Urdu text")
        if has_presentation_forms(text):
            raise ValueError(f"{verse['s']}:{verse['a']}: presentation forms left")
        verse["tr"]["ur"] = text
    for before, after in zip(verses, out):
        stripped = copy.deepcopy(after)
        del stripped["tr"]["ur"]
        before_cmp = copy.deepcopy(before)
        before_cmp["tr"].pop("ur", None)
        if stripped != before_cmp:
            raise ValueError(f"{before['s']}:{before['a']}: other fields changed")
    return out


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--dir", default="assets/quran")
    args = parser.parse_args()
    data_dir = Path(args.dir)

    total = 0
    for chapter in range(1, 115):
        path = data_dir / f"s{chapter:03d}.json"
        verses = json.loads(path.read_text(encoding="utf-8"))
        if len(verses) != EXPECTED_AYAHS[chapter - 1]:
            raise SystemExit(f"{path}: expected {EXPECTED_AYAHS[chapter - 1]} ayahs")
        print(f"Fetching Urdu for surah {chapter:03d} ...", flush=True)
        urdu = fetch_urdu_chapter(chapter)
        if sorted(urdu) != [v["a"] for v in verses]:
            raise SystemExit(f"surah {chapter}: Urdu ayah numbers do not match")
        write_json(path, add_urdu(verses, urdu))
        total += len(verses)
        time.sleep(0.15)

    if total != 6236:
        raise SystemExit(f"expected 6236 verses, got {total}")

    manifest_path = data_dir / "manifest_multi.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    manifest["version"] = MANIFEST_VERSION
    manifest["query"]["translations"] = ",".join(str(i) for i in TRANSLATION_IDS)
    manifest["translations"] = TRANSLATION_META
    manifest["translationIds"] = list(TRANSLATION_IDS)
    manifest["urFetchedAtUtc"] = datetime.now(timezone.utc).strftime("%Y-%m-%d")
    write_json(manifest_path, manifest)

    print(f"Added tr.ur to {total} verses in {data_dir}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
