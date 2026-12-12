// Reads bundled data assets that are not in this repository; see dart_test.yaml.
@Tags(['data'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/tafsir/tafsir_content_parser.dart';
// ignore: depend_on_referenced_packages
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('Urdu parser keeps ur commentary and skips the translation quote', () {
    const html = '''
<p class="ur translation" lang="ur">یہ کتاب ہے<span class="green">(2)</span></p>
<div lang="ur" class="ur "><span class="green">(1)</span> اللہ تعالیٰ فرماتا ہے</div>
''';

    final content = TafsirContentParser.parse(html, 'ur');
    expect(content.sections.length, 1);
    expect(content.sections.first.paragraphs.single.label, '(1)');
    expect(content.plainText, contains('اللہ تعالیٰ فرماتا ہے'));
    expect(content.plainText, isNot(contains('یہ کتاب ہے')));
  });

  test('every Urdu tafsir group parses to readable text', () {
    final file = File('assets/tafsir/ur_as_saadi.sqlite');
    if (!file.existsSync()) {
      markTestSkipped('bundled tafsir not on disk');
      return;
    }
    final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
    addTearDown(db.dispose);

    final count = db.select('SELECT count(*) AS n FROM tafsir').first['n'];
    expect(count, 6236);

    final issues = <String>[];
    final rows = db.select(
      "SELECT ayah_key, text FROM tafsir WHERE text IS NOT NULL AND text <> ''",
    );
    for (final row in rows) {
      final key = row['ayah_key'] as String;
      final content = TafsirContentParser.parse(row['text'] as String, 'ur');
      final plain = content.plainText.trim();
      if (plain.isEmpty) {
        issues.add('$key: empty after parsing');
      } else if (RegExp(r'<[a-zA-Z/]').hasMatch(plain)) {
        issues.add('$key: HTML left in text');
      }
    }
    expect(issues, isEmpty, reason: issues.take(20).join('\n'));
  });

  test('every Urdu ayah has tafsir text through the repository columns', () {
    final file = File('assets/tafsir/ur_as_saadi.sqlite');
    if (!file.existsSync()) {
      markTestSkipped('bundled tafsir not on disk');
      return;
    }
    final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
    addTearDown(db.dispose);

    // The same columns TafsirRepository reads; a missing one throws here.
    final rows = db.select(
      'SELECT ayah_key, group_ayah_key, from_ayah, to_ayah, ayah_keys, text '
      'FROM tafsir',
    );
    final textByKey = {
      for (final row in rows) row['ayah_key'] as String: row['text'] as String?,
    };

    final issues = <String>[];
    for (final row in rows) {
      final key = row['ayah_key'] as String;
      var text = row['text'] as String? ?? '';
      final group = row['group_ayah_key'] as String?;
      if (text.trim().isEmpty && group != null && group != key) {
        text = textByKey[group] ?? '';
      }
      if (text.trim().isEmpty) issues.add('$key: no text, group $group');
    }
    expect(issues, isEmpty, reason: issues.take(20).join('\n'));
  });
}
