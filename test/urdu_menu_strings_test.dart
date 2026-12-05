import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';

void main() {
  test('every language switch with Japanese also has Urdu', () {
    final lines =
        File('lib/core/utils/app_localizations.dart').readAsLinesSync();
    final header = RegExp(r'switch \(\s*language\) \{\s*$');
    final missing = <int>[];
    for (var i = 0; i < lines.length; i++) {
      // A header may wrap: "switch (" on one line, "language) {" on the next.
      final wrapped = i + 1 < lines.length &&
          lines[i].trimRight().endsWith('switch (') &&
          header.hasMatch('switch (${lines[i + 1].trim()}');
      if (!header.hasMatch(lines[i]) && !wrapped) continue;
      var depth = 0;
      var j = wrapped ? i + 1 : i;
      final body = StringBuffer();
      do {
        depth += '{'.allMatches(lines[j]).length - '}'.allMatches(lines[j]).length;
        body.writeln(lines[j]);
        j++;
      } while (depth > 0 && j < lines.length);
      final text = body.toString();
      if (text.contains("'ja' =>") && !text.contains("'ur' =>")) {
        missing.add(i + 1);
      }
    }
    expect(missing, isEmpty, reason: 'switches without Urdu at lines $missing');
  });

  test('an Urdu device language opens with Urdu menus', () {
    expect(AppLocalizations.normalizeLanguageCode('ur'), 'ur');
  });

  test('Urdu menu labels are not the English fallback', () {
    expect(
      AppLocalizations.getSettingsText('language_urdu_desc', 'ur'),
      isNot(AppLocalizations.getSettingsText('language_urdu_desc', 'en')),
    );
    expect(
      AppLocalizations.formatHomeCollectionCount('note', 3, 'ur'),
      isNot(AppLocalizations.formatHomeCollectionCount('note', 3, 'en')),
    );
  });
}
