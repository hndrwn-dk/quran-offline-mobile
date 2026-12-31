# Data sources

The **application source code** is licensed under the [MIT License](LICENSE).

Quran text, translations, tafsir, surah info, and related datasets come from the official sources below. Place them under `assets/` as described in [assets/README.md](assets/README.md).

You are responsible for complying with each provider's terms and license when obtaining and using their data.

---

## 1. Quran verses (required)

Core reading data: Arabic Uthmani text and translations.

| Field | Value |
|-------|--------|
| **Output paths** | `assets/quran/s001.json` … `s114.json`, plus `manifest_multi.json`, `index_juz.json`, `index_pages.json` |
| **Primary API** | [Quran Foundation Content API 4.0](https://apis.quran.foundation/content/api/v4) |
| **Docs** | https://api-docs.quran.foundation/docs/content_apis_versioned/4.0.0/quran-verses-uthmani/ |
| **Compatible import version** | See `DataImporter.currentVersion` in `lib/core/database/importer.dart` |

### Per-surah JSON (`s###.json`)

Each file is a JSON **array** of verse objects. Fields used by the app:

| Key | Meaning |
|-----|---------|
| `s` | Surah id (1–114) |
| `a` | Ayah number |
| `ar` | Arabic text (`text_uthmani`) |
| `tr` | Map of translation codes: `en`, `id`, `zh`, `ja`, `ur` |
| `m` | Metadata: `juz`, `page`, `hizb`, `ruku` |

### Translations used by this app

| Code | Source (Quran.com resource id) | Name |
|------|--------------------------------|------|
| `en` | 20 | Saheeh International |
| `id` | 33 | Indonesian Islamic Affairs Ministry (Kemenag) |
| `zh` | 109 | Muhammad Makin |
| `ja` | 35 | Ryoichi Mita |
| `ur` | 54 | Maulana Muhammad Junagarhi |

Use the Quran Foundation Content API 4.0 (or the public `api.quran.com` mirror) to fetch verses and translations per surah, then shape files to match the schema above.

`tools/generate_quran_json.py` builds the files from scratch. `tools/add_urdu_translation.py` adds only `tr.ur` to existing files and checks that the Arabic text and the other translations stay unchanged. Urdu text is stored as the API sends it, except that Arabic letter presentation forms (for example `U+FEFB` laam-alif) are folded to plain letters; the ornate brackets `U+FD3E`/`U+FD3F` are kept. Urdu readers get the Urdu tafsir (As-Sa'di, section 5) and Urdu surah info (section 4).

Colored `text_uthmani_tajweed` HTML is **not** imported or displayed. It is a different character lineage from `text_uthmani` (see [docs/QURAN_TEXT_INTEGRITY.md](docs/QURAN_TEXT_INTEGRITY.md)). Latin under ayat still uses QUL `transliteration-tajweed.db` (section 4b). Mushaf page layout still ships QPC V2 glyphs (section 6).

### IndoPak script (`indopak/s###.json`)

The Reader and Juz view can show the Arabic in IndoPak script (Settings in the reader's **Aa** sheet; default Uthmani). IndoPak is a different orthography of the same Hafs text, so it has its own text and its own font. The Mushaf stays Uthmani (QPC V2).

| Field | Value |
|-------|--------|
| **Output paths** | `assets/quran/indopak/s001.json` … `s114.json`, plus `manifest.json` |
| **Source** | Quran.com API v4, `GET /api/v4/quran/verses/indopak_nastaleeq?chapter_number={n}` (field `text_indopak_nastaleeq`) |
| **Schema** | JSON array of `{s, a, ip}` |
| **Builder** | `tools/generate_indopak_json.py` |
| **Font** | `assets/fonts/indopak/IndoPakNastaleeq.ttf` (section 6) |

`ip` is stored as the API sends it, except that the ayah-end circle at the end of each ayah (a private-use glyph of the IndoPak font) is removed: the Reader shows its own ayah numbers, and the circle's numbering differs in Al-Fatiha. A pause mark that ends the ayah after a space (with a U+06DF ring) is joined to the last word, without the ring. Private-use marks inside the ayah are kept; only the IndoPak font draws them, so copied and shared text leaves them out. The importer stores `ip` in `verses.arabic_indopak`; Arabic search stays on the Uthmani text.

### Index files

| File | Purpose |
|------|---------|
| `manifest_multi.json` | Dataset metadata (version, translation ids, ayah count) |
| `index_juz.json` | Juz → surah/ayah ranges |
| `index_pages.json` | Mushaf page (1–604) → surah/ayah ranges |

Obtain or build these to match the app's layout (604-page Madani mushaf). The app reads page/juz indices from `assets/quran/index_pages.json` and `assets/quran/index_juz.json`.

### License

Quran text and Quran.com API data are provided by **Quran Foundation**. Review their terms before redistribution:

- https://quran.foundation/
- https://quran.com/

---

## 2. Surah meanings (required)

Localized surah titles/meanings for lists and UI.

| Field | Value |
|-------|--------|
| **Output path** | `assets/quran/surah_meanings.json` |
| **API** | `GET https://api.quran.com/api/v4/chapters?language={lang}` |
| **Languages** | `en`, `id`, `zh`, `ja` |

JSON shape: top-level keys `"1"` … `"114"`, each value an object with language codes and the translated surah name string.

### License

Same as Quran.com / Quran Foundation (see section 1).

---

## 3. Surah display names — manifest + QUL font

Decorative surah titles use the QUL **SurahNameV2** font (`assets/fonts/surah_name_v2.ttf`). Ligatures such as `surah001` render the decorative glyph in Mushaf headers, lists, search, and the reader.

Arabic surah titles as plain text (and surah IDs) come from `manifest.json` only. Legacy per-surah SVG files (`s001.svg` … `s114.svg`) are **not** bundled or used by the app.

| Field | Value |
|-------|--------|
| **Output** | `assets/quran/surah_names/manifest.json` (canonical: `data/bundled/quran/surah_names/manifest.json`) |
| **Font** | `assets/fonts/surah_name_v2.ttf` — see section 6 |
| **Runtime** | `surah_names_provider.dart` reads `id` + `display`; `SurahNameGlyph` uses `SurahNameV2` ligatures |

---

## 4. Surah info — QUL (required for “Tentang surat”)

Long-form surah introductions (English, Indonesian and Urdu). Chinese and Japanese readers see the English one.

| Field | Value |
|-------|--------|
| **Output paths** | `assets/quran/surah_info/en_surah_info.sqlite`, `assets/quran/surah_info/id_surah_info.sqlite`, `assets/quran/surah_info/ur_surah_info.sqlite` |
| **Source** | [Quranic Universal Library (QUL)](https://qul.tarteel.ai/) — Surah Info resources |
| **Runtime table** | `surah_infos` with columns `surah_number`, `text`, `short_text` |
| **Bundle version** | See `SurahInfoConfig.bundleVersion` in `lib/core/surah_info/surah_info_config.dart` |

Download or export the official QUL surah-info SQLite bundles for English, Indonesian and Urdu ("Surah Info - Urdu") and place them at the paths above.

### License

QUL content is subject to **QUL / Tarteel** terms. Review before use:

- https://qul.tarteel.ai/
- https://github.com/TarteelAI/quranic-universal-library

---

## 4b. Transliteration — QUL tajweed (required for Latin under ayat)

Tajweed-aligned Latin transliteration for every ayah.

| Field | Value |
|-------|--------|
| **Canonical path** | `data/bundled/quran/transliteration/transliteration-tajweed.db` |
| **Output path** | `assets/quran/transliteration/transliteration-tajweed.db` |
| **Source** | [QUL Transliteration resources](https://qul.tarteel.ai/) — tajweed transliteration export |
| **Runtime table** | `transliterations` with columns `sura`, `ayah`, `ayah_key`, `text` |
| **Bundle version** | See `TransliterationConfig.bundleVersion` in `lib/core/transliteration/transliteration_config.dart` |

Place the QUL SQLite in `data/bundled/quran/transliteration/`, then run `bash scripts/qo.sh sync` before run or release build. The file is **not** committed to GitHub.

### License

Same as QUL (section 4).

---

## 5. Tafsir — QUL (required for tafsir panel)

Per-ayah tafsir SQLite bundles.

| File | Language | Work |
|------|----------|------|
| `assets/tafsir/en_ibn_kathir.sqlite` | English | Ibn Kathir |
| `assets/tafsir/id_as_saadi.sqlite` | Indonesian | As-Sa'di |
| `assets/tafsir/zh_mokhtasar.sqlite` | Chinese | Mokhtasar |
| `assets/tafsir/ja_mokhtasar.sqlite` | Japanese | Mokhtasar |
| `assets/tafsir/ur_as_saadi.sqlite` | Urdu | As-Sa'di (QUL "Tafsir As-Saadi - Urdu") |

| Field | Value |
|-------|--------|
| **Source** | [QUL Tafsir resources](https://qul.tarteel.ai/) |
| **Runtime table** | `tafsir` with `ayah_key`, `group_ayah_key`, `text`, … |
| **Bundle version** | See `TafsirConfig.bundleVersion` in `lib/core/tafsir/tafsir_config.dart` |

### License

Same as QUL (section 4). Tafsir works have their own scholarly copyrights; use only through permitted QUL exports.

---

## 6. Arabic & UI fonts (required to build)

| File | Family | Source |
|------|--------|--------|
| `assets/fonts/DigitalKhattV2.otf` | DigitalKhattV2 (default Arabic text outside the Mushaf) | [QUL Digital Khatt V2 font](https://qul.tarteel.ai/resources/font/digital-khatt-v2-font) (OFL 1.1, `assets/fonts/digital_khatt/OFL.txt`) |
| `assets/fonts/uthmanic_hafs_v22.ttf` | UthmanicHafsV22 | [King Fahd Complex](https://fonts.qurancomplex.gov.sa/) |
| `assets/fonts/KFGQPC Uthmanic Script HAFS Regular.otf` | KFGQPCUthmanic | King Fahd Complex |
| `assets/fonts/ScheherazadeNew-Regular.ttf` | ScheherazadeNew | [SIL](https://software.sil.org/scheherazade/) (OFL 1.1, `assets/fonts/scheherazade_new/OFL.txt`) |
| `assets/fonts/surah_name_v2.ttf` | SurahNameV2 | [QUL Surah name font v2](https://qul.tarteel.ai/) |
| `assets/fonts/qpc_v2/p1.ttf` … `p604.ttf` | `QpcV2Page{n}` | [QUL QPC V2 page fonts](https://qul.tarteel.ai/) |
| `assets/fonts/roboto/Roboto-{Regular,Medium,SemiBold,Bold}.ttf` | Roboto (UI text) | [Roboto](https://github.com/google/fonts/tree/main/ofl/roboto) v3.015 (OFL 1.1, `assets/fonts/roboto/OFL.txt`). Static 400/500/600/700 instances of the variable font at normal width, subset to Latin ranges. Glyphs outside the subset fall back to the system font. |
| `assets/fonts/indopak/IndoPakNastaleeq.ttf` | IndoPakNastaleeq (IndoPak script in the Reader and Juz view only) | [QUL "Indopak Nastaleeq font"](https://qul.tarteel.ai/resources/font/indopak-nastaleeq-font) (ttf in the download), which is "AlQuran IndoPak by QuranWBW" v2.100 by Ayman Siddiqui ([QuranWBW.com](https://quranwbw.com)), based on the Al Qalam Quran Majeed fonts. Not open source. Licence as published on the [QUL licence tab](https://qul.tarteel.ai/resources/font/indopak-nastaleeq-font?tab=licence) ("Sadaqa-e-Jaria", read 2026-12-31): it may be bundled in free apps with no ads and no paywall, with clear credit to the author; the font files may not be sold, modified or relicensed, and no derivative fonts may be made. The file is bundled byte-identical to the QUL download (MD5 `51aff7449ae51ff5b54ea98eed919504`) and is credited in the app. The font's own name table also asks for written notice to QuranWBW.com before distribution. Not in this repository; it is part of the release data. |
| `assets/fonts/noto_nastaliq_urdu/NotoNastaliqUrdu.ttf` | NotoNastaliqUrdu (Urdu translation, tafsir and surah info only) | [Noto Nastaliq Urdu](https://github.com/google/fonts/tree/main/ofl/notonastaliqurdu) v3.009 from google/fonts (`ofl/notonastaliqurdu/NotoNastaliqUrdu[wght].ttf`, commit `8b0a1d0`; upstream [notofonts/nastaliq](https://github.com/notofonts/nastaliq)). Variable font (wght 400–700), unmodified. OFL 1.1, `assets/fonts/noto_nastaliq_urdu/OFL.txt`. Menus stay on the system font. |

Mushaf pages use **QPC V2** only (QUL 15-line layout + word script + 604 page fonts). QPC V4 Tajweed is not in the app and is not bundled.

See also `assets/fonts/README.md`.

---

## 7. Audio recitation (not in `assets/`)

Recitation is **not** bundled. The app streams or caches MP3s at runtime.

| Field | Value |
|-------|--------|
| **Provider** | [EveryAyah.com](https://everyayah.com/) |
| **Cache location** | App documents directory (`audio/{reciterId}/`) |
| **URL pattern** | `{reciter.baseUrl}/{SSS}{AAA}.mp3` (e.g. `001001.mp3`) |

### License

EveryAyah audio is subject to EveryAyah's terms. Attribution is shown in the app under Tentang → Kredit & sumber.

---

## 8. Explore catalogs (required)

Jelajahi tab content: dua, science, themes, reflection, and Asmaul Husna. Place JSON locally (same layout as Quran/tafsir folders).

| File | Feature |
|------|---------|
| `assets/duas/duas_catalog.json` | Dua & daily adhkar |
| `assets/science/science_catalog.json` | Science & Quran |
| `assets/themes/life_themes_catalog.json` | Life themes |
| `assets/reflection/calendar_lenses_catalog.json` | Calendar reflection lenses |
| `assets/reflection/weekly_rotation_catalog.json` | Weekly reflection rotation |
| `assets/asma/asmaul_husna_catalog.json` | 99 names of Allah |

Each file is a versioned JSON catalog consumed by the matching provider under `lib/core/providers/`. Schemas are validated by tests in `test/*_catalog_test.dart`.

Asma catalog can be regenerated from your source inputs with a local build pipeline. Other catalogs are curated content — obtain from a project maintainer or your own build pipeline.

### License

Curated app content; ayah references point to Quran text covered in section 1.

---

## Setup checklist

1. Clone this repository.
2. `flutter pub get`
3. `dart run build_runner build --delete-conflicting-outputs`
4. Fill `assets/` per [assets/README.md](assets/README.md) using the sources above.
5. `flutter run`

If verse import fails or the reader shows "No verses found", verify `s001.json`–`s114.json` exist and match `DataImporter.currentVersion`.

---

## Attribution in the app

Credits shown under **Tentang → Kredit & sumber** come from `lib/core/constants/app_credits.dart`. Update that file together with this one whenever a source, font or edition changes.
