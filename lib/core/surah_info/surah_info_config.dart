/// Bundled QUL surah info SQLite files (read-only at runtime).
abstract final class SurahInfoConfig {
  /// Bump whenever any bundled surah info file changes (including a corrected
  /// file under the same name). Installed copies are replaced only when this
  /// differs from the version saved at the last copy.
  static const bundleVersion = 1;

  static const assetByLanguage = <String, String>{
    'en': 'assets/quran/surah_info/en_surah_info.sqlite',
    'id': 'assets/quran/surah_info/id_surah_info.sqlite',
    'ur': 'assets/quran/surah_info/ur_surah_info.sqlite',
  };

  static String? assetPathForLanguage(String qulLanguage) {
    return assetByLanguage[qulLanguage];
  }

  static String fileNameForLanguage(String qulLanguage) {
    final path = assetPathForLanguage(qulLanguage);
    if (path == null) return '';
    return path.split('/').last;
  }
}
