import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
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
import 'package:quran_offline/core/utils/font_licenses.dart';
import 'package:quran_offline/features/reader/widgets/ayah_tafsir_panel.dart';

import 'support/mushaf_real_pages.dart';

/// Empty database whose translation search fails for [failing] languages.
class _FailingDb extends AppDatabase {
  _FailingDb(this.failing) : super.forTesting(NativeDatabase.memory());

  final Set<String> failing;

  @override
  Future<List<Verse>> searchVerses(String query, String lang) {
    if (failing.contains(lang)) {
      return Future.error(StateError('search failed for $lang'));
    }
    return super.searchVerses(query, lang);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('urduMatchIndices', () {
    test('keeps order and stops at the limit', () {
      final texts = ['وہ a', 'b', 'وه c', 'وہ d'];
      final folded = ArabicSearchNormalizer.normalizeUrduForSearch('وہ');
      expect(
        ArabicSearchNormalizer.urduMatchIndices(
          (texts: texts, folded: folded, limit: 100),
        ),
        [0, 2, 3],
      );
      expect(
        ArabicSearchNormalizer.urduMatchIndices(
          (texts: texts, folded: folded, limit: 2),
        ),
        [0, 2],
      );
      expect(
        ArabicSearchNormalizer.urduMatchIndices(
          (texts: texts, folded: folded, limit: 0),
        ),
        isEmpty,
      );
    });
  });

  group('verse search across languages', () {
    Future<List<SearchResult>> search(Set<String> failing) async {
      final db = _FailingDb(failing);
      // Placeholder fixture text, not a real translation.
      await db.into(db.verses).insert(
            const Verse(
              surahId: 2,
              ayahNo: 153,
              page: 23,
              juz: 2,
              arabic: 'x',
              trId: 'fixture sabar text',
            ),
          );
      final container = ProviderContainer(
        overrides: [
          settingsProvider.overrideWith(
            (ref) => StaticTestSettings(
              AppSettings(language: 'ur', appLanguage: 'id'),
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
      container.read(searchQueryProvider.notifier).state = 'sabar';
      return container.read(enhancedSearchResultsProvider.future);
    }

    test('one failing language does not drop the search', () async {
      final results = await search({'ur'});
      final verse = results.where((r) => r.type == 'verse').toList();
      expect(verse, hasLength(1));
      expect(verse.single.matchLanguage, 'id');
      expect((verse.single.source as SurahSource).surahId, 2);
    });

    test('every language failing still reports the error', () async {
      await expectLater(search({'ur', 'id'}), throwsStateError);
    });
  });

  group('font licences', () {
    test('every licence file exists and is bundled', () {
      final pubspec = File('pubspec.yaml').readAsStringSync();
      for (final path in fontLicenseAssets.values) {
        expect(File(path).existsSync(), isTrue, reason: path);
        expect(pubspec, contains('- $path'), reason: path);
        expect(File(path).readAsStringSync(), contains('SIL OPEN FONT LICENSE'));
      }
    });
  });

  group('tafsir section header height', () {
    Future<double> extentAt(
      WidgetTester tester,
      String lang,
      double scale,
    ) async {
      late double extent;
      await tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(scale)),
            child: Builder(
              builder: (context) {
                extent = tafsirSectionHeaderExtent(context, lang);
                return const SizedBox();
              },
            ),
          ),
        ),
      );
      return extent;
    }

    testWidgets('stays 44 for non-Urdu languages at any scale', (tester) async {
      expect(await extentAt(tester, 'en', 1.0), 44);
      expect(await extentAt(tester, 'en', 2.0), 44);
    });

    testWidgets('grows so one Urdu line fits at larger text scales',
        (tester) async {
      expect(await extentAt(tester, 'ur', 1.0), 44);
      final big = await extentAt(tester, 'ur', 1.5);
      // 14 sp titleSmall x 1.5 x 2.4 line height = 50.4, plus padding.
      expect(big, greaterThan(50.4));
      expect(await extentAt(tester, 'ur', 2.0), greaterThan(big));
    });
  });
}
