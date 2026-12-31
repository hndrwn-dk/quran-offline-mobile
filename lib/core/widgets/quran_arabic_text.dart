import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:quran_offline/core/constants/quran_fonts.dart';
import 'package:quran_offline/core/utils/quran_script_text.dart';

/// Renders Quran Arabic (`ar`) codepoint-for-codepoint.
///
/// Default face is Digital Khatt V2 (Reader, Explore, share, library, etc.).
/// Mushaf keeps its own Uthmanic / QPC V2 widgets and does not use this.
/// No letter rewriting, no span coalescing, no sukun substitution.
class QuranArabicText extends StatelessWidget {
  final String arabic;
  final double fontSize;
  final Color defaultColor;
  final TextDirection textDirection;
  final TextAlign textAlign;
  final double height;
  final bool selectable;
  /// Defaults to [QuranFonts.digitalKhattV2]. Pass [QuranFonts.uthmanicHafsV22]
  /// only when a non-Mushaf caller must keep the old Uthmanic face.
  final String? fontFamily;

  const QuranArabicText({
    super.key,
    required this.arabic,
    required this.fontSize,
    this.defaultColor = Colors.black,
    this.textDirection = TextDirection.rtl,
    this.textAlign = TextAlign.right,
    this.height = 1.7,
    this.selectable = true,
    this.fontFamily,
  });

  static TextStyle arabicDisplayStyle({
    required double fontSize,
    required Color color,
    double height = 1.7,
    bool isLightTheme = false,
    String? fontFamily,
  }) {
    final family = fontFamily ?? QuranFonts.digitalKhattV2;
    return TextStyle(
      fontSize: fontSize,
      fontFamily: family,
      fontFamilyFallback: switch (family) {
        QuranFonts.digitalKhattV2 => QuranFonts.digitalKhattFallbacks,
        QuranFonts.indopakNastaleeq => QuranFonts.indopakFallbacks,
        _ => QuranFonts.uthmanicFallbacks,
      },
      height: height,
      color: color,
      locale: const Locale('ar'),
    );
  }

  TextStyle quranArabicStyle({
    double? fontSize,
    Color? color,
    double? height,
  }) {
    return arabicDisplayStyle(
      fontSize: fontSize ?? this.fontSize,
      color: color ?? defaultColor,
      height: height ?? this.height,
      fontFamily: fontFamily,
    );
  }

  /// The selection toolbar, with Copy and Share leaving out the IndoPak
  /// font's private-use marks: other apps cannot draw them. Look Up and
  /// Search Web would pass the marks on unchanged, so they are left out of
  /// text that has them.
  Widget _contextMenu(BuildContext context, EditableTextState state) {
    final marked = QuranScriptText.stripPrivateUse(arabic) != arabic;
    final items = [
      for (final item in state.contextMenuButtonItems)
        if (item.type == ContextMenuButtonType.copy)
          item.copyWith(onPressed: () => copySelection(state))
        else if (item.type == ContextMenuButtonType.share)
          item.copyWith(onPressed: () => shareSelection(state))
        else if (!marked ||
            (item.type != ContextMenuButtonType.lookUp &&
                item.type != ContextMenuButtonType.searchWeb))
          item,
    ];
    return AdaptiveTextSelectionToolbar.buttonItems(
      anchors: state.contextMenuAnchors,
      buttonItems: items,
    );
  }

  /// Copies the selected text without private-use marks and closes the
  /// toolbar, as the default Copy does.
  @visibleForTesting
  static Future<void> copySelection(EditableTextState state) async {
    final value = state.textEditingValue;
    final selected = value.selection.textInside(value.text);
    if (selected.isEmpty) return;
    await Clipboard.setData(
      ClipboardData(text: QuranScriptText.stripPrivateUse(selected)),
    );
    state.hideToolbar();
    state.userUpdateTextEditingValue(
      value.copyWith(
        selection: TextSelection.collapsed(offset: value.selection.end),
      ),
      SelectionChangedCause.toolbar,
    );
  }

  /// Shares the selected text without private-use marks.
  @visibleForTesting
  static Future<void> shareSelection(EditableTextState state) async {
    final value = state.textEditingValue;
    final selected = value.selection.textInside(value.text);
    if (selected.isEmpty) return;
    state.hideToolbar();
    await SharePlus.instance.share(
      ShareParams(text: QuranScriptText.stripPrivateUse(selected)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = quranArabicStyle();
    return Localizations.override(
      context: context,
      locale: const Locale('ar'),
      child: selectable
          ? SelectableText(
              arabic,
              style: style,
              textDirection: textDirection,
              textAlign: textAlign,
              contextMenuBuilder: _contextMenu,
            )
          : Text(
              arabic,
              style: style,
              textDirection: textDirection,
              textAlign: textAlign,
            ),
    );
  }
}
