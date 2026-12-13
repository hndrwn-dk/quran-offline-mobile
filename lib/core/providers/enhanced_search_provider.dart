import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/database/database.dart' show Verse;
import 'package:quran_offline/core/models/reader_source.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/search_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/arabic_search_normalizer.dart';
import 'package:quran_offline/core/utils/translation_cleaner.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';

enum SearchVerseMatchKind { reference, translation, arabic }

class SearchResult {
  final String type; // 'verse', 'surah', 'juz', 'page'
  final String title;
  final String? subtitle;
  final ReaderSource source;
  final SearchVerseMatchKind? verseMatchKind;

  /// Translation language of a translation match, so the title can be laid
  /// out and styled for that language (Urdu). Null for other results.
  final String? matchLanguage;

  SearchResult({
    required this.type,
    required this.title,
    this.subtitle,
    required this.source,
    this.verseMatchKind,
    this.matchLanguage,
  });
}

String _verseResultKey(int surahId, int ayahNo) => '$surahId:$ayahNo';

/// Translation columns verse search looks in: the translation language
/// first, then the menu language when it differs.
List<String> searchTranslationLanguages(AppSettings settings) {
  final langs = [settings.language];
  if (settings.appLanguage != settings.language) {
    langs.add(settings.appLanguage);
  }
  return langs;
}

final enhancedSearchResultsProvider =FutureProvider<List<SearchResult>>((ref) async {
  final query = ref.watch(searchQueryProvider);
  final settings = ref.watch(settingsProvider);
  final appLanguage = settings.appLanguage;

  if (query.isEmpty) return [];

  await Future.delayed(const Duration(milliseconds: 300));

  final currentQuery = ref.read(searchQueryProvider);
  if (currentQuery != query) {
    return [];
  }

  final results = <SearchResult>[];
  final verseKeys = <String>{};
  final queryLower = query.toLowerCase().trim();
  final juzLabel = AppLocalizations.getMenuText('juz', appLanguage);
  final pageLabel = AppLocalizations.getMenuText('page', appLanguage);
  final db = ref.read(databaseProvider);

  void addVerseResult(SearchResult result, int surahId, int ayahNo) {
    final key = _verseResultKey(surahId, ayahNo);
    if (!verseKeys.add(key)) return;
    results.add(result);
  }

  // Search surahs
  final surahsAsync = ref.read(surahNamesProvider);
  surahsAsync.whenData((surahs) {
    for (final surah in surahs) {
      if (surah.id.toString() == query ||
          surah.englishName.toLowerCase().contains(queryLower) ||
          surah.arabicName.contains(query)) {
        results.add(SearchResult(
          type: 'surah',
          title: surah.englishName,
          source: SurahSource(surah.id),
        ));
      }
    }
  });

  // Search Juz (1-30)
  if (queryLower == 'juz' || RegExp(r'^(juz|پارہ)\s*\d+$', caseSensitive: false).hasMatch(queryLower)) {
    final juzMatch = RegExp(r'\d+').firstMatch(queryLower);
    if (juzMatch != null) {
      final juzNo = int.tryParse(juzMatch.group(0)!);
      if (juzNo != null && juzNo >= 1 && juzNo <= 30) {
        results.add(SearchResult(
          type: 'juz',
          title: '$juzLabel $juzNo',
          source: JuzSource(juzNo),
        ));
      }
    }
  } else {
    final juzNo = int.tryParse(query);
    if (juzNo != null && juzNo >= 1 && juzNo <= 30) {
      results.add(SearchResult(
        type: 'juz',
        title: '$juzLabel $juzNo',
        source: JuzSource(juzNo),
      ));
    }
  }

  // Search Pages (1-604)
  if (queryLower == 'page' || RegExp(r'^(page|صفحہ)\s*\d+$', caseSensitive: false).hasMatch(queryLower)) {
    final pageMatch = RegExp(r'\d+').firstMatch(queryLower);
    if (pageMatch != null) {
      final pageNo = int.tryParse(pageMatch.group(0)!);
      if (pageNo != null && pageNo >= 1 && pageNo <= 604) {
        results.add(SearchResult(
          type: 'page',
          title: '$pageLabel $pageNo',
          source: PageSource(pageNo),
        ));
      }
    }
  } else {
    final pageNo = int.tryParse(query);
    if (pageNo != null && pageNo >= 1 && pageNo <= 604) {
      results.add(SearchResult(
        type: 'page',
        title: '$pageLabel $pageNo',
        source: PageSource(pageNo),
      ));
    }
  }

  // Search by Ayat Number (format: "X:Y")
  final ayatNumberPattern = RegExp(r'^(\d+)\s*:\s*(\d+)$');
  final ayatMatch = ayatNumberPattern.firstMatch(query.trim());
  if (ayatMatch != null) {
    final surahId = int.tryParse(ayatMatch.group(1)!);
    final ayahNo = int.tryParse(ayatMatch.group(2)!);

    if (surahId != null &&
        ayahNo != null &&
        surahId >= 1 &&
        surahId <= 114 &&
        ayahNo >= 1) {
      final verses = await db.getVersesByRange(surahId, ayahNo, ayahNo);

      if (verses.isNotEmpty) {
        surahsAsync.when(
          data: (surahs) {
            final surah = surahs.firstWhere(
              (s) => s.id == surahId,
              orElse: () => SurahInfo(
                id: surahId,
                arabicName: '',
                englishName: 'Surah $surahId',
                englishMeaning: '',
              ),
            );

            addVerseResult(
              SearchResult(
                type: 'verse',
                title: 'QS $surahId:$ayahNo',
                subtitle: surah.englishName,
                source: SurahSource(surahId, targetAyahNo: ayahNo),
                verseMatchKind: SearchVerseMatchKind.reference,
              ),
              surahId,
              ayahNo,
            );
          },
          loading: () {},
          error: (_, __) {},
        );
      }
    }
  }

  // Search verses (Arabic text) — before translation so Arabic queries surface ayah text
  if (ArabicSearchNormalizer.containsArabic(query)) {
    final arabicResults = await db.searchVersesByArabic(query);
    for (final verse in arabicResults) {
      addVerseResult(
        SearchResult(
          type: 'verse',
          title: ArabicSearchNormalizer.snippetForDisplay(verse.arabic),
          subtitle: 'QS ${verse.surahId}:${verse.ayahNo}',
          source: SurahSource(verse.surahId, targetAyahNo: verse.ayahNo),
          verseMatchKind: SearchVerseMatchKind.arabic,
        ),
        verse.surahId,
        verse.ayahNo,
      );
    }
  }

  // Search verses (translation text). When the translation language differs
  // from the menu language (Urdu with Indonesian menus), also search the
  // menu language, so words typed in the menu language and the suggestion
  // chips still find ayahs. Each result shows the text that matched.
  // The languages are searched in parallel, and one failing does not drop
  // the others' results; only when every language fails does the error show.
  final langs = searchTranslationLanguages(settings);
  Object? firstError;
  StackTrace? firstStack;
  final perLang = await Future.wait([
    for (final lang in langs)
      db.searchVerses(query, lang).then<List<Verse>?>((v) => v,
          onError: (Object e, StackTrace s) {
        // The error can quote the SQL parameters, i.e. the user's query.
        if (kDebugMode) debugPrint('searchVerses($lang) failed: $e');
        firstError ??= e;
        firstStack ??= s;
        return null;
      }),
  ]);
  if (firstError != null && perLang.every((r) => r == null)) {
    Error.throwWithStackTrace(firstError!, firstStack!);
  }

  for (var i = 0; i < langs.length; i++) {
    final lang = langs[i];
    final verseResults = perLang[i] ?? const <Verse>[];

    for (final verse in verseResults) {
      final rawTranslation = VerseTranslation.orFallback(verse, lang);
      addVerseResult(
        SearchResult(
          type: 'verse',
          title: TranslationCleaner.clean(rawTranslation),
          subtitle: 'QS ${verse.surahId}:${verse.ayahNo}',
          source: SurahSource(verse.surahId, targetAyahNo: verse.ayahNo),
          verseMatchKind: SearchVerseMatchKind.translation,
          matchLanguage: lang,
        ),
        verse.surahId,
        verse.ayahNo,
      );
    }
  }

  return results;
});
