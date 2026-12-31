import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';

/// "Mushaf page turn" choice (Seperti buku / Geser / Langsung) with a hint
/// for the selected option. Used by Settings and the Mushaf text settings.
///
/// The options always sit in one row, as on a default-size phone. Labels are
/// never truncated or wrapped: icons go first when space runs out, and a
/// label that still does not fit in a third of the width (large display or
/// font size) is scaled down to fit, so no segment shows a cramped two-line
/// label such as "Seperti / buku".
class MushafPageTurnPicker extends StatelessWidget {
  const MushafPageTurnPicker({
    super.key,
    required this.value,
    required this.onChanged,
    required this.language,
  });

  final MushafPageTurn value;
  final ValueChanged<MushafPageTurn> onChanged;
  final String language;

  static const _options = [
    (MushafPageTurn.curl, AppIcons.book, 'page_turn_curl', 'page_turn_hint_curl'),
    (MushafPageTurn.slide, AppIcons.swap, 'page_turn_slide', 'page_turn_hint_slide'),
    (MushafPageTurn.none, AppIcons.bolt, 'page_turn_none', 'page_turn_hint_none'),
  ];

  /// Horizontal space a segment spends besides its label (padding, borders,
  /// rounded up from the measured 27.5).
  static const double _segmentChrome = 28;

  /// Breathing room kept beside a shrunk label.
  static const double _fitMargin = 6;

  /// Icon plus the gap after it.
  static const double _iconSpace = 18 + 8;

  String _text(String key) => AppLocalizations.getSettingsText(key, language);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hintKey = _options.firstWhere((o) => o.$1 == value).$4;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            // Measure with the weight the labels are drawn in: Text turns
            // bold when the system Bold Text setting is on.
            final baseStyle = theme.textTheme.labelLarge ?? const TextStyle();
            final style = MediaQuery.boldTextOf(context)
                ? baseStyle.merge(const TextStyle(fontWeight: FontWeight.bold))
                : baseStyle;
            final scaler = MediaQuery.textScalerOf(context);
            final segment = constraints.maxWidth / _options.length;
            double widestOf(Iterable<String> texts) => texts
                .map((t) => _labelWidth(t, style, scaler))
                .reduce((a, b) => a > b ? a : b);
            final labels = [for (final o in _options) _text(o.$3)];
            final widest = widestOf(labels);
            final icons = widest + _iconSpace + _segmentChrome <= segment;
            // One shared scale, so all three labels stay the same size when
            // the widest one has to shrink to fit its third of the row.
            final fit = math.min(
              1.0,
              math.max(0.0, segment - _segmentChrome - _fitMargin) / widest,
            );
            final labelStyle = fit < 1 && style.fontSize != null
                ? TextStyle(fontSize: style.fontSize! * fit)
                : null;
            return SegmentedButton<MushafPageTurn>(
              key: const Key('mushaf-page-turn'),
              showSelectedIcon: false,
              style: const ButtonStyle(
                visualDensity: VisualDensity.compact,
                padding: WidgetStatePropertyAll(
                  EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
              segments: [
                for (final (turn, icon, label, _) in _options)
                  ButtonSegment<MushafPageTurn>(
                    value: turn,
                    icon: icons ? AppIcon(icon, size: 18) : null,
                    label: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        _text(label),
                        style: labelStyle,
                        textAlign: TextAlign.center,
                        softWrap: false,
                        maxLines: 1,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ),
              ],
              selected: {value},
              onSelectionChanged: (selection) => onChanged(selection.first),
            );
          },
        ),
        const SizedBox(height: 8),
        Text(
          _text(hintKey),
          key: const Key('mushaf-page-turn-hint'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  static double _labelWidth(String text, TextStyle style, TextScaler scaler) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }
}
