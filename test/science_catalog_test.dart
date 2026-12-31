// Reads bundled data assets that are not in this repository; see dart_test.yaml.
@Tags(['data'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('science catalog has unique ids and valid ayah ranges', () {
    final catalogFile = File('assets/science/science_catalog.json');
    expect(catalogFile.existsSync(), isTrue);

    final catalog =
        jsonDecode(catalogFile.readAsStringSync()) as Map<String, dynamic>;
    final entries = catalog['entries'] as List<dynamic>;

    final maxAyah = <int, int>{};
    for (var s = 1; s <= 114; s++) {
      final path = 'assets/quran/s${s.toString().padLeft(3, '0')}.json';
      final list = jsonDecode(File(path).readAsStringSync()) as List<dynamic>;
      var max = 0;
      for (final item in list) {
        final a = (item as Map<String, dynamic>)['a'] as int;
        if (a > max) max = a;
      }
      maxAyah[s] = max;
    }

    final ids = <String>{};
    final ranges = <String>{};

    for (final raw in entries) {
      final entry = raw as Map<String, dynamic>;
      final id = entry['id'] as String;
      expect(ids.add(id), isTrue, reason: 'duplicate id $id');

      for (final field in ['title', 'summary', 'scienceNote']) {
        final map = entry[field] as Map<String, dynamic>;
        for (final lang in ['id', 'en', 'zh', 'ja']) {
          expect(map[lang], isNotEmpty, reason: '$id missing $field.$lang');
        }
      }

      final refs = entry['ayahRefs'] as List<dynamic>;
      expect(refs, isNotEmpty);

      final rangeParts = <String>[];
      for (final refRaw in refs) {
        final ref = refRaw as Map<String, dynamic>;
        final surah = ref['surah'] as int;
        final from = ref['from'] as int;
        final to = (ref['to'] as int?) ?? from;

        expect(surah, inInclusiveRange(1, 114));
        expect(from, greaterThan(0));
        expect(to, greaterThanOrEqualTo(from));
        expect(maxAyah.containsKey(surah), isTrue);
        expect(from, lessThanOrEqualTo(maxAyah[surah]!));
        expect(to, lessThanOrEqualTo(maxAyah[surah]!));

        rangeParts.add('$surah:$from:$to');
      }

      final rangeKey = rangeParts.join('|');
      expect(ranges.add(rangeKey), isTrue, reason: 'duplicate range $rangeKey ($id)');
    }

    expect(entries.length, greaterThanOrEqualTo(15));
  });
}
