import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';

void main() {
  test('every language switch with Japanese also has Urdu', () {
    final lines =
        File('lib/core/utils/app_localizations.dart').readAsLinesSync();
    final missing = <int>[];
    for (var i = 0; i < lines.length; i++) {
      if (!RegExp(r'switch \(language\) \{\s*$').hasMatch(lines[i])) continue;
      var depth = 0;
      var j = i;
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
