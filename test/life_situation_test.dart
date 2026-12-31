import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/models/dua_entry.dart';
import 'package:quran_offline/core/models/theme_entry.dart';
import 'package:quran_offline/core/providers/dua_catalog_provider.dart';
import 'package:quran_offline/core/providers/theme_catalog_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/features/dua/life_situation.dart';

Future<DuaCatalog> _loadDuaCatalog() async {
  final raw = await rootBundle.loadString('assets/duas/duas_catalog.json');
  final json = jsonDecode(raw) as Map<String, dynamic>;
  final items = (json['entries'] as List<dynamic>)
      .map((e) => DuaEntry.fromJson(e as Map<String, dynamic>))
      .toList();
  return DuaCatalog(version: json['version'] as int? ?? 1, entries: items);
}

Future<ThemeCatalog> _loadThemeCatalog() async {
  final raw =
      await rootBundle.loadString('assets/themes/life_themes_catalog.json');
  final json = jsonDecode(raw) as Map<String, dynamic>;
  final items = (json['entries'] as List<dynamic>)
      .map((e) => ThemeEntry.fromJson(e as Map<String, dynamic>))
      .toList();
  return ThemeCatalog(version: json['version'] as int? ?? 1, entries: items);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('buildLifeSituationBuckets merges daily duas and reflections',
      tags: ['data'], () async {
    final duaCatalog = await _loadDuaCatalog();
    final themeCatalog = await _loadThemeCatalog();
    final buckets = buildLifeSituationBuckets(
      duaCatalog: duaCatalog,
      themeCatalog: themeCatalog,
    );

    expect(buckets, isNotEmpty);
    var lastIndex = -1;
    for (final bucket in buckets) {
      final index = lifeSituationCategoryOrder.indexOf(bucket.categoryKey);
      expect(index, greaterThan(lastIndex));
      lastIndex = index;
    }

    final trials = buckets.firstWhere((b) => b.categoryKey == 'trials');
    expect(trials.duas, isNotEmpty);
    expect(trials.reflections, isNotEmpty);

    final hereafter =
        buckets.firstWhere((b) => b.categoryKey == 'world_hereafter');
    expect(hereafter.duas, isNotEmpty);
    expect(hereafter.reflections, isNotEmpty);

    final totalDuas =
        buckets.fold<int>(0, (sum, bucket) => sum + bucket.duas.length);
    final totalReflections = buckets.fold<int>(
      0,
      (sum, bucket) => sum + bucket.reflections.length,
    );
    expect(totalDuas, duaCatalog.byCategory('daily').length);
    expect(totalReflections, themeCatalog.entries.length);
  });

  test('every group used by the bundled catalogs is a Tema hidup group',
      tags: ['data'], () async {
    final duaCatalog = await _loadDuaCatalog();
    final themeCatalog = await _loadThemeCatalog();
    final used = <String, String>{
      for (final e in themeCatalog.entries)
        normalizeLifeSituationCategory(e.category): e.id,
      for (final e in duaCatalog.byCategory('daily'))
        normalizeLifeSituationCategory(e.theme!): e.id,
    };
    for (final MapEntry(key: group, value: id) in used.entries) {
      expect(
        lifeSituationCategoryOrder,
        contains(group),
        reason: '$id uses group "$group", which Tema hidup does not show',
      );
    }
  });

  test('worship and wealth reflections get their own buckets', () {
    ThemeEntry entry(String id, String category) => ThemeEntry(
          id: id,
          category: category,
          sort: 0,
          title: const LocalizedText(id: 't', en: 't', zh: 't', ja: 't'),
          summary: const LocalizedText(id: 's', en: 's', zh: 's', ja: 's'),
          reflection: const LocalizedText(id: 'r', en: 'r', zh: 'r', ja: 'r'),
          ayahRefs: const [DuaAyahRef(surah: 2, from: 45, to: 45)],
        );
    final buckets = buildLifeSituationBuckets(
      duaCatalog: const DuaCatalog(version: 1, entries: []),
      themeCatalog: ThemeCatalog(
        version: 1,
        entries: [entry('a', 'worship'), entry('b', 'wealth')],
      ),
    );
    expect(buckets.map((b) => b.categoryKey), ['worship', 'wealth']);
    expect(buckets.every((b) => b.reflections.length == 1), isTrue);
  });

  test('every Tema hidup group has a name in every language', () {
    for (final key in lifeSituationCategoryOrder) {
      for (final lang in ['id', 'en', 'zh', 'ja', 'ur']) {
        expect(
          AppLocalizations.getThemeCategoryLabel(key, lang),
          isNot(key),
          reason: '$key has no $lang label',
        );
      }
    }
  });

  test('normalizeLifeSituationCategory maps hereafter to world_hereafter', () {
    expect(normalizeLifeSituationCategory('hereafter'), 'world_hereafter');
    expect(normalizeLifeSituationCategory('trials'), 'trials');
  });
}
