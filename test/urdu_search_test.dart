import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/ai_search_provider.dart';
import 'package:quran_offline/core/providers/enhanced_search_provider.dart';
import 'package:quran_offline/core/providers/search_provider.dart';
import 'package:quran_offline/features/search/ai_search_query_kind.dart';
import 'package:quran_offline/features/search/search_screen.dart';
import 'package:quran_offline/features/search/widgets/ai_result_card.dart';
import 'package:quran_offline/features/search/widgets/tanya_search_results.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Urdu is written in Arabic script, so Urdu queries look like Arabic ones.
const _urduQuery = 'صبر';

Widget _card(AiSearchHit hit, String lang) {
  return AiResultCard(
    typeLabel: hit.type,
    title: hit.docId,
    sourceRef: hit.refKey,
    showKurasiBadge: false,
  );
}

List<Override> _overrides(List<SearchResult> classic, {String query = _urduQuery}) {
  return [
    aiSearchEnabledProvider.overrideWith((ref) => true),
    tanyaCardBuilderProvider.overrideWith((ref) => _card),
    searchQueryProvider.overrideWith((ref) => query),
    enhancedSearchResultsProvider.overrideWith((ref) async => classic),
    aiSearchResultsProvider.overrideWith(
      (ref) async => const AiSearchResults(groups: []),
    ),
  ];
}

SearchResult _translation() {
  return SearchResult(
    type: 'verse',
    title: 'urdu translation hit',
    source: const SurahSource(2, targetAyahNo: 153),
    verseMatchKind: SearchVerseMatchKind.translation,
    matchLanguage: 'ur',
  );
}

SearchResult _arabic() {
  return SearchResult(
    type: 'verse',
    title: 'arabic hit',
    source: const SurahSource(1, targetAyahNo: 1),
    verseMatchKind: SearchVerseMatchKind.arabic,
  );
}

Future<void> _pump(WidgetTester tester, List<SearchResult> classic) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: _overrides(classic),
      child: const MaterialApp(home: SearchScreen()),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // SearchScreen reads settings, which load from SharedPreferences.
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('an Urdu juz or page query goes directly there', () {
    final juz = SearchResult(
      type: 'juz',
      title: 'پارہ 30',
      source: const JuzSource(30),
    );
    expect(detectAiSearchQueryKind('پارہ 30', [juz]), AiSearchQueryKind.direct);
    expect(detectAiSearchQueryKind(_urduQuery, [_arabic()]), AiSearchQueryKind.arabic);
  });

  testWidgets('an Urdu query with only translation matches shows them',
      (tester) async {
    await _pump(tester, [_translation()]);

    expect(find.byKey(const Key('ai_search_group_translation')), findsOneWidget);
    expect(find.text('urdu translation hit', findRichText: true), findsOneWidget);
  });

  testWidgets('an Urdu query with Arabic and translation matches links both',
      (tester) async {
    await _pump(tester, [_arabic(), _translation()]);

    expect(find.byKey(const Key('ai_search_group_arabic')), findsOneWidget);
    expect(
      find.byKey(const Key('ai_search_arabic_see_translations')),
      findsOneWidget,
    );
  });

  testWidgets('an Arabic query with no translation matches shows no link',
      (tester) async {
    await _pump(tester, [_arabic()]);

    expect(find.byKey(const Key('ai_search_group_arabic')), findsOneWidget);
    expect(
      find.byKey(const Key('ai_search_arabic_see_translations')),
      findsNothing,
    );
  });
}
