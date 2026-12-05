import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/enhanced_search_provider.dart';
import 'package:quran_offline/core/providers/quick_search_provider.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/search_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';

import 'support/mushaf_real_pages.dart';

// Urdu readers type the juz and page words in Urdu.
const _juz = 'پارہ 1';
const _page = 'صفحہ 604';

ProviderContainer _container() {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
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
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('verse search', () {
    Future<List<SearchResult>> search(String query) async {
      final container = _container();
      await container.read(surahNamesProvider.future);
      container.read(searchQueryProvider.notifier).state = query;
      return container.read(enhancedSearchResultsProvider.future);
    }

    test('"$_juz" finds juz 1', () async {
      final results = await search(_juz);
      final juz = results.where((r) => r.type == 'juz').toList();
      expect(juz, hasLength(1));
      expect((juz.single.source as JuzSource).juzNo, 1);
    });

    test('"$_page" finds page 604', () async {
      final results = await search(_page);
      final page = results.where((r) => r.type == 'page').toList();
      expect(page, hasLength(1));
      expect((page.single.source as PageSource).pageNo, 604);
    });
  });

  group('quick search', () {
    Future<List<QuickSearchResult>> search(String query) async {
      final container = _container();
      await container.read(surahNamesProvider.future);
      container.read(quickSearchQueryProvider.notifier).state = query;
      return container.read(quickSearchResultsProvider.future);
    }

    test('"$_juz" finds juz 1', () async {
      final results = await search(_juz);
      final juz = results.where((r) => r.type == 'juz').toList();
      expect(juz, hasLength(1));
      expect((juz.single.source as JuzSource).juzNo, 1);
    });

    test('"$_page" finds page 604', () async {
      final results = await search(_page);
      final page = results.where((r) => r.type == 'page').toList();
      expect(page, hasLength(1));
      expect((page.single.source as PageSource).pageNo, 604);
    });
  });
}
