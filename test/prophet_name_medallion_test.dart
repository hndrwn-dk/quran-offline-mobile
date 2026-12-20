import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/features/dua/widgets/prophet_name_medallion.dart';

const _keys = [
  'adam', 'nuh', 'hud', 'ibrahim', 'lut', 'yusuf', 'ayyub', //
  'syuaib', 'musa', 'sulaiman', 'yunus', 'zakaria', 'isa', 'muhammad',
];

Widget _app(ThemeData theme, String key, String language) {
  return MaterialApp(
    theme: theme,
    home: Center(
      child: ProphetNameMedallion(
        name: ProphetMedallionName.of(key)!,
        language: language,
      ),
    ),
  );
}

void main() {
  test('Latin names match the row titles', () {
    for (final key in _keys) {
      final name = ProphetMedallionName.of(key)!;
      expect(
        'Nabi ${name.latinFor('id')}',
        AppLocalizations.getDuaProphetName(key, 'id'),
      );
      for (final language in ['en', 'zh', 'ja', 'ur']) {
        expect(
          'Prophet ${name.latinFor(language)}',
          AppLocalizations.getDuaProphetName(key, 'en'),
        );
      }
    }
  });

  test('every prophet has its own Arabic name', () {
    final arabic = {for (final k in _keys) ProphetMedallionName.of(k)!.arabic};
    expect(arabic, hasLength(_keys.length));
  });

  test('an unknown prophet has no medallion', () {
    expect(ProphetMedallionName.of('other'), isNull);
  });

  for (final (label, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('shows both names in the $label theme colors', (tester) async {
      for (final key in _keys) {
        await tester.pumpWidget(_app(theme, key, 'id'));
        await tester.pumpAndSettle();
        final name = ProphetMedallionName.of(key)!;
        for (final text in [name.arabic, name.latinId.toUpperCase()]) {
          expect(
            tester.widget<Text>(find.text(text)).style!.color,
            theme.colorScheme.onTint,
          );
        }
        expect(tester.takeException(), isNull);
      }
    });
  }
}
