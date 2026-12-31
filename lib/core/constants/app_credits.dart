/// One credited resource: what it is, who made it, and where its terms are.
///
/// The text follows each source's own credit wording (QUL's "How to credit"
/// line where there is one), so it is not translated.
class CreditEntry {
  const CreditEntry({
    required this.name,
    required this.url,
    this.by,
    this.license,
  });

  final String name;
  final String? by;

  /// Licence name, only where the source publishes one.
  final String? license;
  final String url;

  /// "by · licence", or null when neither is known. The licence never breaks
  /// across two lines.
  String? get detail {
    final parts =
        [by, license?.replaceAll(' ', '\u00A0')].whereType<String>();
    return parts.isEmpty ? null : parts.join(' · ');
  }
}

/// A group of credits; [titleKey] is an `AppLocalizations.getSettingsText` key.
class CreditSection {
  const CreditSection({required this.titleKey, required this.entries});

  final String titleKey;
  final List<CreditEntry> entries;
}

/// Everything bundled in or streamed by the app that needs a credit.
///
/// Keep this in step with DATA_SOURCES.md. QUL entries use the credit wording
/// and licence link that QUL asks for on each resource page.
class AppCredits {
  AppCredits._();

  static const _qul = 'https://qul.tarteel.ai/resources';
  static const _kfgqpc = 'King Fahd Glorious Quran Printing Complex';
  static const _quranEnc = 'QuranEnc.com';

  static const sections = <CreditSection>[
    CreditSection(
      titleKey: 'credits_section_main',
      entries: [
        CreditEntry(
          name: 'Quran Foundation (Quran.com)',
          url: 'https://quran.foundation/',
        ),
        CreditEntry(
          name: 'Quranic Universal Library (QUL)',
          by: 'Tarteel',
          url: 'https://qul.tarteel.ai/',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_mushaf',
      entries: [
        CreditEntry(
          name: 'KFGQPC V2 layout (1421H print)',
          license: 'CC BY 4.0',
          url: '$_qul/mushaf-layout/kfgqpc-v2-layout-1421h-print?tab=licence',
        ),
        CreditEntry(
          name: 'QPC V2 Glyph - Word by Word',
          by: _kfgqpc,
          url: '$_qul/quran-script/qpc-v2-glyph-word-by-word?tab=licence',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_translations',
      entries: [
        CreditEntry(
          name: 'Bahasa Indonesia',
          by: 'Kementerian Agama RI',
          license: _quranEnc,
          url: '$_qul/translation/indonesian-islamic-affairs-ministry'
              '?tab=licence',
        ),
        CreditEntry(
          name: 'English',
          by: 'Saheeh International, Noor International Center',
          license: _quranEnc,
          url: '$_qul/translation/saheeh-international?tab=licence',
        ),
        CreditEntry(
          name: '中文',
          by: 'Muhammad Makin',
          license: _quranEnc,
          url: '$_qul/translation/muhammad-makin?tab=licence',
        ),
        CreditEntry(
          name: '日本語',
          by: 'Ryoichi Mita',
          license: _quranEnc,
          url: '$_qul/translation/ryoichi-mita?tab=licence',
        ),
        CreditEntry(
          name: 'اردو',
          by: 'Muhammad Junagarhi',
          license: _quranEnc,
          url: '$_qul/translation/maulana-muhammad-junagarhi?tab=licence',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_tafsir',
      entries: [
        CreditEntry(
          name: "Tafsir al-Sa'di (Indonesian)",
          by: "Abd al-Rahman ibn Nasir al-Sa'di",
          license: _quranEnc,
          url: '$_qul/tafsir/tafsir-as-saadi-indonesian?tab=licence',
        ),
        CreditEntry(
          name: 'Tafsir Ibn Kathir (English)',
          by: 'Ibn Kathir, published by Darussalam',
          url: '$_qul/tafsir/tafsir-ibn-kathir-english?tab=licence',
        ),
        CreditEntry(
          name: 'Al-Mukhtasar (Chinese)',
          by: 'Tafsir Center for Quranic Studies',
          license: _quranEnc,
          url: '$_qul/tafsir/chinese-abridged-explanation-of-the-quran'
              '?tab=licence',
        ),
        CreditEntry(
          name: 'Al-Mukhtasar (Japanese)',
          by: 'Tafsir Center for Quranic Studies',
          license: _quranEnc,
          url: '$_qul/tafsir/japanese-abridged-explanation-of-the-quran'
              '?tab=licence',
        ),
        CreditEntry(
          name: "Tafsir al-Sa'di (Urdu)",
          by: "Abd al-Rahman ibn Nasir al-Sa'di",
          license: _quranEnc,
          url: '$_qul/tafsir/tafsir-as-saadi-urdu?tab=licence',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_surah_info',
      entries: [
        CreditEntry(
          name: 'Surah Info - Indonesian',
          by: 'Quran Printing Complex',
          url: '$_qul/surah-info/surah-info-indonesian?tab=licence',
        ),
        CreditEntry(
          name: 'Surah Info - English',
          by: 'Sayyid Abul Ala Maududi',
          url: '$_qul/surah-info/surah-info-english?tab=licence',
        ),
        CreditEntry(
          name: 'Surah Info - Urdu',
          by: 'Sayyid Abul Ala Maududi',
          url: '$_qul/surah-info/surah-info-urdu?tab=licence',
        ),
        CreditEntry(
          name: 'English transliteration (Tajweed)',
          license: 'Public domain',
          url: '$_qul/transliteration/english-transliteration-tajweed'
              '?tab=licence',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_audio',
      entries: [
        CreditEntry(name: 'EveryAyah', url: 'https://everyayah.com/'),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_fonts',
      entries: [
        CreditEntry(
          name: 'Digital Khatt V2',
          by: 'Amine Anane and DigitalKhatt contributors',
          license: 'OFL 1.1',
          url: '$_qul/font/digital-khatt-v2-font?tab=licence',
        ),
        CreditEntry(
          name: 'QPC V2 Font',
          by: _kfgqpc,
          url: '$_qul/font/qpc-v2-font?tab=licence',
        ),
        CreditEntry(
          name: 'QPC Hafs font',
          by: _kfgqpc,
          url: '$_qul/font/qpc-hafs-font?tab=licence',
        ),
        CreditEntry(
          name: 'Indopak Nastaleeq font',
          by: 'Ayman Siddiqui',
          url: '$_qul/font/indopak-nastaleeq-font?tab=licence',
        ),
        CreditEntry(
          name: 'Surah name font v2',
          license: 'CC BY 4.0',
          url: '$_qul/font/surah-name-font-v2?tab=licence',
        ),
        CreditEntry(
          name: 'Scheherazade New',
          by: 'SIL Global',
          license: 'OFL 1.1',
          url: 'https://software.sil.org/scheherazade/',
        ),
        CreditEntry(
          name: 'Noto Nastaliq Urdu',
          by: 'The Noto Project Authors',
          license: 'OFL 1.1',
          url: 'https://fonts.google.com/noto/specimen/Noto+Nastaliq+Urdu',
        ),
        CreditEntry(
          name: 'Roboto',
          by: 'The Roboto Project Authors',
          license: 'OFL 1.1',
          url: 'https://fonts.google.com/specimen/Roboto',
        ),
      ],
    ),
    CreditSection(
      titleKey: 'credits_section_icons',
      entries: [
        CreditEntry(
          name: 'Flaticon',
          // Lists the Flaticon page of every icon.
          url: 'https://github.com/hndrwn-dk/quran-offline-mobile/blob/main/'
              'assets/icon/ICON_CREDITS.md',
        ),
      ],
    ),
  ];
}
