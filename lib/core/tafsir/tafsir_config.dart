/// Bundled QUL tafsir SQLite files (read-only at runtime).
abstract final class TafsirConfig {
  /// Bump whenever any bundled tafsir file changes (including a corrected
  /// file under the same name). Installed copies are replaced only when this
  /// differs from the version saved at the last copy.
  static const bundleVersion = 2;

  static const assetByLanguage = <String, String>{
    'id': 'assets/tafsir/id_as_saadi.sqlite',
    'en': 'assets/tafsir/en_ibn_kathir.sqlite',
    'zh': 'assets/tafsir/zh_mokhtasar.sqlite',
    'ja': 'assets/tafsir/ja_mokhtasar.sqlite',
    'ur': 'assets/tafsir/ur_as_saadi.sqlite',
  };

  /// Translation languages without their own bundled tafsir use another
  /// language's tafsir. Every translation language has one at the moment.
  static const _tafsirLanguageFallback = <String, String>{};

  /// The tafsir language used for [translationLanguage].
  static String tafsirLanguageFor(String translationLanguage) {
    return _tafsirLanguageFallback[translationLanguage] ?? translationLanguage;
  }

  static String? assetPathForLanguage(String translationLanguage) {
    return assetByLanguage[tafsirLanguageFor(translationLanguage)];
  }

  static String fileNameForLanguage(String translationLanguage) {
    final path = assetPathForLanguage(translationLanguage);
    if (path == null) return '';
    return path.split('/').last;
  }
}
