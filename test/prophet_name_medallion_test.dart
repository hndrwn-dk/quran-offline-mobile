import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/features/dua/widgets/prophet_name_medallion.dart';

const _keys = [
  'adam', 'nuh', 'hud', 'ibrahim', 'lut', 'yusuf', 'ayyub', //
  'syuaib', 'musa', 'sulaiman', 'yunus', 'zakaria', 'isa', 'muhammad',
];

void main() {
  test('every prophet has its own Arabic name', () {
    final names = {for (final k in _keys) ProphetNameMedallion.arabicNameOf(k)};
    expect(names, hasLength(_keys.length));
    expect(names, isNot(contains(null)));
  });

  test('an unknown prophet has no medallion', () {
    expect(ProphetNameMedallion.arabicNameOf('other'), isNull);
  });

  for (final (label, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('shows only the Arabic name in the $label theme colors',
        (tester) async {
      for (final key in _keys) {
        final name = ProphetNameMedallion.arabicNameOf(key)!;
        await tester.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Center(child: ProphetNameMedallion(arabicName: name)),
          ),
        );
        await tester.pumpAndSettle();
        final text = tester.widget<Text>(find.byType(Text));
        expect(text.data, name);
        expect(text.style!.color, theme.colorScheme.onTint);
        // Same footprint as the icon box of the other Jelajahi rows.
        expect(
          tester.getSize(find.byType(ProphetNameMedallion)),
          const Size.square(40),
        );
      }
    });
  }
}
