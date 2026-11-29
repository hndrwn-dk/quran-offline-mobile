import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';

void main() {
  const keys = [
    'highlight',
    'change_highlight',
    'add_note',
    'edit_note',
    'bookmark',
    'remove_bookmark',
  ];
  const languages = ['id', 'en', 'zh', 'ja'];

  test('every ayah action label exists in every UI language', () {
    for (final key in keys) {
      for (final language in languages) {
        final label = AppLocalizations.getAyahActionLabel(key, language);
        expect(label, isNotEmpty, reason: '$key/$language');
        expect(label, isNot(key), reason: '$key/$language falls back to the key');
      }
    }
  });

  test('Indonesian labels are not the English ones', () {
    for (final key in keys) {
      expect(
        AppLocalizations.getAyahActionLabel(key, 'id'),
        isNot(AppLocalizations.getAyahActionLabel(key, 'en')),
        reason: key,
      );
    }
  });

  test('set and already-set forms differ', () {
    for (final language in languages) {
      String l(String k) => AppLocalizations.getAyahActionLabel(k, language);
      expect(l('highlight'), isNot(l('change_highlight')));
      expect(l('add_note'), isNot(l('edit_note')));
      expect(l('bookmark'), isNot(l('remove_bookmark')));
    }
  });
}
