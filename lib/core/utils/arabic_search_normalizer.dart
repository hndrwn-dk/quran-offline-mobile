/// Normalizes Arabic for verse search matching (not for altering stored Quran text).
class ArabicSearchNormalizer {
  ArabicSearchNormalizer._();

  static final _arabicScript = RegExp(r'[\u0600-\u06FF\u0750-\u077F\u08A0-\u08FF]');
  static final _tashkeel = RegExp(
    r'[\u064B-\u065F\u0670\u06D6-\u06ED]',
  );

  static bool containsArabic(String text) {
    return _arabicScript.hasMatch(text);
  }

  /// Strips diacritics and unifies common letter variants for substring search.
  static String normalizeForSearch(String input) {
    var s = input.replaceAll(RegExp(r'<[^>]+>'), '');
    s = s.replaceAll(_tashkeel, '');
    s = s.replaceAll('\u0640', ''); // tatweel
    s = s.replaceAll(RegExp(r'[\u0622\u0623\u0625\u0671]'), '\u0627');
    s = s.replaceAll('\u0649', '\u064A'); // alif maqsura -> yaa
    s = s.replaceAll('\u06DF', '');
    s = s.replaceAll('\u06DD', ''); // end of ayah mark
    return s.trim();
  }

  static final _urduMarks = RegExp(
    r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]',
  );
  static final _urduYeh = RegExp(r'[\u064A\u0649]');
  static final _urduHeh = RegExp(r'[\u0647\u06C0\u06C2\u06C3\u0629]');

  /// Folds Urdu letter variants so a query and the stored Urdu translation
  /// match however either was typed: Arabic yeh and alef maksura to Farsi
  /// yeh, Arabic kaf to keheh, Arabic heh, heh with hamza and teh marbuta to
  /// heh goal; tatweel and diacritics are removed. Lowercases any Latin text
  /// so the match stays case-insensitive like SQL LIKE.
  static String normalizeUrduForSearch(String input) {
    return input
        .replaceAll(_urduMarks, '')
        .replaceAll(_urduYeh, '\u06CC')
        .replaceAll('\u0643', '\u06A9')
        .replaceAll(_urduHeh, '\u06C1')
        .toLowerCase();
  }

  /// Indices of [texts] whose Urdu fold contains [folded] (already folded),
  /// in order, at most [limit]. Runs in a background isolate via `compute`.
  static List<int> urduMatchIndices(
    ({List<String> texts, String folded, int limit}) args,
  ) {
    final out = <int>[];
    if (args.limit <= 0) return out;
    for (var i = 0; i < args.texts.length; i++) {
      if (normalizeUrduForSearch(args.texts[i]).contains(args.folded)) {
        out.add(i);
        if (out.length >= args.limit) break;
      }
    }
    return out;
  }

  /// Short display snippet for search result titles.
  static String snippetForDisplay(String arabic, {int maxLength = 72}) {
    final plain = arabic.replaceAll(RegExp(r'<[^>]+>'), '').trim();
    if (plain.length <= maxLength) return plain;
    return '…${plain.substring(plain.length - maxLength + 1)}';
  }
}
