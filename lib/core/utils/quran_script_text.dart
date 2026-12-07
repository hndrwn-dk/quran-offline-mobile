import 'package:quran_offline/core/constants/quran_fonts.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/bismillah.dart';

/// Ayah text and the face that draws it, for the chosen [QuranScript].
///
/// IndoPak is its own orthography (Quran.com `text_indopak_nastaleeq`), not a
/// font swap: its text only renders correctly with [QuranFonts.indopakNastaleeq],
/// and Uthmani text only with the Uthmani faces. So the text and the font are
/// always picked together here. When a verse has no IndoPak text (data file
/// missing), the Uthmani text and font are used.
class QuranScriptText {
  const QuranScriptText._({
    required this.text,
    required this.isIndopak,
  });

  /// Text to draw on screen (may hold private-use marks of the IndoPak font).
  final String text;

  /// True when [text] is the IndoPak text.
  final bool isIndopak;

  /// IndoPak letters are smaller than Digital Khatt V2 at the same size
  /// (alef 0.657 em vs 0.783 em). Scaling by 1.2 keeps IndoPak at least as
  /// large as the Uthmani text for the same Arabic size setting.
  static const double indopakSizeScale = 1.2;

  /// IndoPak has taller marks above and below the line than Uthmani.
  static const double indopakLineHeight = 1.9;

  /// IndoPak Bismillah, as in 1:1 of the IndoPak data without its stop sign.
  static const String indopakBismillah = 'بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِیْمِ';

  static final RegExp _privateUse = RegExp('[-]');
  static final RegExp _spaces = RegExp(r' {2,}');

  factory QuranScriptText.of(Verse verse, QuranScript script) {
    final indopak = verse.arabicIndopak?.trim();
    if (script == QuranScript.indopak && indopak != null && indopak.isNotEmpty) {
      return QuranScriptText._(text: indopak, isIndopak: true);
    }
    return QuranScriptText._(text: verse.arabic, isIndopak: false);
  }

  /// Bismillah block text for [script].
  static QuranScriptText bismillah(QuranScript script) {
    return script == QuranScript.indopak
        ? const QuranScriptText._(text: indopakBismillah, isIndopak: true)
        : const QuranScriptText._(text: Bismillah.arabic, isIndopak: false);
  }

  /// Font family for [text]; null keeps the default (Digital Khatt V2).
  String? get fontFamily => isIndopak ? QuranFonts.indopakNastaleeq : null;

  /// Font size for [text] given the Uthmani size at this spot.
  double fontSize(double uthmaniSize) =>
      isIndopak ? uthmaniSize * indopakSizeScale : uthmaniSize;

  /// Line height for [text] given the Uthmani line height at this spot.
  double lineHeight(double uthmaniHeight) =>
      isIndopak ? indopakLineHeight : uthmaniHeight;

  /// [text] for copy and share: other apps cannot draw the IndoPak font's
  /// private-use marks, so they are removed.
  String get plain => stripPrivateUse(text);

  static String stripPrivateUse(String text) {
    if (!_privateUse.hasMatch(text)) return text;
    return text.replaceAll(_privateUse, '').replaceAll(_spaces, ' ').trim();
  }
}
