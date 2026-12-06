import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/enhanced_search_provider.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/search_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/arabic_search_normalizer.dart';

import 'support/mushaf_real_pages.dart';

String _fold(String s) => ArabicSearchNormalizer.normalizeUrduForSearch(s);

// Neutral sample words (not Quran text): Urdu letters spelled with their
// Arabic-keyboard look-alikes.
const _urduForms = '\u06CC\u06C1 \u06A9\u062A\u0627\u0628'; // Farsi yeh, heh goal, keheh
const _arabicForms = '\u064A\u0647 \u0643\u062A\u0627\u0628'; // Arabic yeh, Arabic heh, Arabic kaf

Future<AppDatabase> _db(Map<int, String> trUrByAyah) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  for (final e in trUrByAyah.entries) {
    await db.into(db.verses).insert(
          VersesCompanion.insert(
            surahId: 1,
            ayahNo: e.key,
            page: 1,
            juz: 1,
            arabic: 'x',
            trEn: Value('english ${e.key}'),
            trUr: Value(e.value),
          ),
        );
  }
  return db;
}

List<String> _bundledUrduTranslations() {
  final texts = <String>[];
  for (var i = 1; i <= 114; i++) {
    final path = 'assets/quran/s${i.toString().padLeft(3, '0')}.json';
    final ayahs = jsonDecode(File(path).readAsStringSync()) as List;
    for (final a in ayahs) {
      texts.add(((a as Map)['tr'] as Map)['ur'] as String? ?? '');
    }
  }
  return texts;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('normalizeUrduForSearch', () {
    test('folds Arabic yeh and alef maksura to Farsi yeh', () {
      expect(_fold('\u064A'), '\u06CC');
      expect(_fold('\u0649'), '\u06CC');
      expect(_fold('\u06CC'), '\u06CC');
    });

    test('folds Arabic kaf to keheh', () {
      expect(_fold('\u0643'), '\u06A9');
      expect(_fold('\u06A9'), '\u06A9');
    });

    test('folds heh variants and teh marbuta to heh goal', () {
      for (final ch in ['\u0647', '\u06C0', '\u06C2', '\u06C3', '\u0629']) {
        expect(_fold(ch), '\u06C1', reason: ch.codeUnitAt(0).toRadixString(16));
      }
    });

    test('keeps heh doachashmee, which is a different letter', () {
      expect(_fold('\u06BE'), '\u06BE');
    });

    test('removes tatweel and diacritics', () {
      expect(_fold('\u06A9\u0640\u062A\u0627\u0628'), '\u06A9\u062A\u0627\u0628');
      expect(
        _fold('\u06A9\u064E\u062A\u0651\u0670\u0627\u0628\u0610\u06E1'),
        '\u06A9\u062A\u0627\u0628',
      );
    });

    test('keeps every other Arabic and Urdu letter unchanged', () {
      // U+0621..U+064A except the folded kaf, heh, teh marbuta and yeh, plus
      // the Urdu-only letters and alef madda / hamza forms used in tr_ur.
      final letters = <int>[
        for (var cp = 0x0621; cp <= 0x064A; cp++)
          if (cp != 0x0629 && cp != 0x0640 && cp != 0x0643 &&
              cp != 0x0647 && cp != 0x0649 && cp != 0x064A &&
              !(cp >= 0x063B && cp <= 0x063F))
            cp,
        0x0679, 0x067E, 0x0686, 0x0688, 0x0691, 0x0698, 0x06A9, 0x06AF,
        0x06BA, 0x06BE, 0x06C1, 0x06CC, 0x06D2, 0x06D4, 0x060C, 0x061F,
      ];
      final text = String.fromCharCodes(letters);
      expect(_fold(text), text);
    });

    test('lowercases Latin text', () {
      expect(_fold('Allah'), 'allah');
    });

    test('both spellings fold to the same string', () {
      expect(_fold(_arabicForms), _fold(_urduForms));
    });
  });

  group('AppDatabase.searchVerses for Urdu', () {
    test('a query with Urdu letters finds text stored with Arabic letters',
        () async {
      final db = await _db({1: '\u0627\u0648\u0644 $_arabicForms \u0622\u062E\u0631', 2: '\u062F\u0648\u0633\u0631\u0627'});
      addTearDown(db.close);
      final hits = await db.searchVerses(_urduForms, 'ur');
      expect(hits.map((v) => v.ayahNo), [1]);
    });

    test('a query with Arabic letters finds text stored with Urdu letters',
        () async {
      final db = await _db({1: '\u062F\u0648\u0633\u0631\u0627', 2: '\u0627\u0648\u0644 $_urduForms \u0622\u062E\u0631'});
      addTearDown(db.close);
      final hits = await db.searchVerses(_arabicForms, 'ur');
      expect(hits.map((v) => v.ayahNo), [2]);
    });

    test('a query of only diacritics finds nothing', () async {
      final db = await _db({1: _urduForms});
      addTearDown(db.close);
      expect(await db.searchVerses('\u064E', 'ur'), isEmpty);
    });

    test('other languages still use plain matching', () async {
      final db = await _db({1: _urduForms});
      addTearDown(db.close);
      expect((await db.searchVerses('ENGLISH 1', 'en')).length, 1);
    });
  });

  test(
    'real tr_ur text keeps every letter except marks and folded variants',
    () {
      final texts = _bundledUrduTranslations();
      expect(texts, hasLength(6236));

      bool isMark(int cp) =>
          (cp >= 0x0610 && cp <= 0x061A) ||
          (cp >= 0x064B && cp <= 0x065F) ||
          cp == 0x0670 ||
          (cp >= 0x06D6 && cp <= 0x06ED) ||
          cp == 0x0640;
      const variants = {
        0x064A: 0x06CC, 0x0649: 0x06CC, 0x0643: 0x06A9, 0x0647: 0x06C1,
        0x06C0: 0x06C1, 0x06C2: 0x06C1, 0x06C3: 0x06C1, 0x0629: 0x06C1,
      };
      String expected(String t) => String.fromCharCodes([
            for (final cp in t.runes)
              if (!isMark(cp)) variants[cp] ?? cp,
          ]).toLowerCase();

      for (final t in texts) {
        expect(_fold(t), expected(t));
      }

      // Cost of one Urdu query: fold every stored ayah and match.
      final query = _fold(_arabicForms);
      final sw = Stopwatch()..start();
      for (final t in texts) {
        _fold(t).contains(query);
      }
      sw.stop();
      // ignore: avoid_print
      print('Folding ${texts.length} Urdu ayahs took ${sw.elapsedMilliseconds} ms');
    },
    skip: File('assets/quran/s001.json').existsSync()
        ? false
        : 'bundled verse data not present',
  );

  test('enhanced search finds an Urdu ayah typed with variant letters',
      () async {
    final db = await _db({7: '\u0627\u0648\u0644 $_arabicForms \u0622\u062E\u0631'});
    final container = ProviderContainer(
      overrides: [
        settingsProvider.overrideWith(
          (ref) => StaticTestSettings(
            AppSettings(language: 'ur', appLanguage: 'ur'),
          ),
        ),
        surahNamesProvider.overrideWith((ref) async => []),
        databaseProvider.overrideWithValue(db),
      ],
    );
    addTearDown(() async {
      container.dispose();
      await db.close();
    });

    await container.read(surahNamesProvider.future);
    container.read(searchQueryProvider.notifier).state = _urduForms;
    final results = await container.read(enhancedSearchResultsProvider.future);

    final verses = results
        .where((r) => r.verseMatchKind == SearchVerseMatchKind.translation)
        .toList();
    expect(verses, hasLength(1));
    expect(verses.single.matchLanguage, 'ur');
    expect((verses.single.source as SurahSource).targetAyahNo, 7);
  });
}
