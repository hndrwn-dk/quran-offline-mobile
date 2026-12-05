import 'package:flutter/widgets.dart';
import 'package:quran_offline/core/database/database.dart';

/// The one place that maps a translation language code to a verse column.
///
/// Every screen that shows a translation goes through [of], so a new
/// language only has to be added here (and in the importer and search).
class VerseTranslation {
  VerseTranslation._();

  /// Translation languages offered in Settings, in display order.
  static const List<String> codes = ['id', 'en', 'zh', 'ja', 'ur'];

  /// Raw (uncleaned) translation for [lang]. Unknown codes use English.
  static String? of(Verse verse, String lang) {
    return switch (lang) {
      'en' => verse.trEn,
      'id' => verse.trId,
      'zh' => verse.trZh,
      'ja' => verse.trJa,
      'ur' => verse.trUr,
      _ => verse.trEn,
    };
  }

  /// [of], then English, then Indonesian, then empty.
  static String orFallback(Verse verse, String lang) {
    return of(verse, lang) ?? verse.trEn ?? verse.trId ?? '';
  }

  static bool isRtl(String lang) => lang == 'ur';

  /// True when the first letter-like character of [text] is in an Arabic
  /// script block, so the text should be laid out right-to-left. Used where
  /// the language of a string is not known (search and AI result titles).
  static bool looksRtl(String text) {
    for (final rune in text.runes) {
      if (_isArabicScript(rune)) return true;
      if (_isStrongLtr(rune)) return false;
    }
    return false;
  }

  static bool _isArabicScript(int cp) =>
      (cp >= 0x0600 && cp <= 0x06FF) ||
      (cp >= 0x0750 && cp <= 0x077F) ||
      (cp >= 0x08A0 && cp <= 0x08FF) ||
      (cp >= 0xFB50 && cp <= 0xFDFF) ||
      (cp >= 0xFE70 && cp <= 0xFEFF);

  static bool _isStrongLtr(int cp) =>
      (cp >= 0x41 && cp <= 0x5A) ||
      (cp >= 0x61 && cp <= 0x7A) ||
      (cp >= 0xC0 && cp <= 0x24F) ||
      (cp >= 0x3040 && cp <= 0x30FF) ||
      (cp >= 0x4E00 && cp <= 0x9FFF);

  static TextDirection direction(String lang) =>
      isRtl(lang) ? TextDirection.rtl : TextDirection.ltr;

  /// Locale hint so the engine picks script-appropriate fallback fonts
  /// (Nastaliq for Urdu on Android).
  static Locale? locale(String lang) =>
      lang == 'ur' ? const Locale('ur') : null;

  /// Extra line height Urdu needs; null keeps the caller's own height.
  static double? lineHeight(String lang) => lang == 'ur' ? 1.9 : null;

  /// [base] with the Urdu locale and line height when [lang] is Urdu.
  static TextStyle? style(String lang, TextStyle? base) {
    if (!isRtl(lang)) return base;
    return (base ?? const TextStyle()).copyWith(
      locale: locale(lang),
      height: lineHeight(lang),
    );
  }

  /// Lays [child] (translation text) out right-to-left and right-aligned for
  /// Urdu. Other languages get [child] unchanged.
  static Widget wrap(String lang, Widget child) {
    if (!isRtl(lang)) return child;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Align(
        alignment: AlignmentDirectional.topStart,
        child: child,
      ),
    );
  }
}
