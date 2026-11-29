import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';

/// Warm amber-gold highlight — readable on light backgrounds (replaces pure yellow).
const kHighlightYellowArgb = 0xFFC4920A;

/// Stored in DB for highlights created before the palette update.
final int kLegacyHighlightYellowArgb = Colors.yellow.toARGB32();

bool isHighlightYellow(int argb) =>
    argb == kHighlightYellowArgb || argb == kLegacyHighlightYellowArgb;

/// Map legacy bright yellow rows to the new display/picker value.
int normalizeHighlightColor(int argb) =>
    argb == kLegacyHighlightYellowArgb ? kHighlightYellowArgb : argb;

/// True when two stored highlight values are the same palette slot (legacy yellow included).
bool highlightColorsMatch(int a, int b) =>
    normalizeHighlightColor(a) == normalizeHighlightColor(b);

Color highlightDisplayColor(int argb) => Color(normalizeHighlightColor(argb));

// Predefined highlight colors with icons
final highlightColors = [
  kHighlightYellowArgb,
  Colors.orange.toARGB32(),
  Colors.pink.toARGB32(),
  Colors.red.toARGB32(),
  Colors.purple.toARGB32(),
  Colors.blue.toARGB32(),
  Colors.cyan.toARGB32(),
  Colors.green.toARGB32(),
  Colors.teal.toARGB32(),
];

// Get icon for highlight color
AppIconData getHighlightIcon(int colorValue) {
  final normalized = normalizeHighlightColor(colorValue);
  final color = Color(normalized);
  if (isHighlightYellow(normalized)) {
    return AppIcons.star;
  } else if (color == Colors.orange || color.value == Colors.orange.toARGB32()) {
    return AppIcons.flame;
  } else if (color == Colors.pink || color.value == Colors.pink.toARGB32()) {
    return AppIcons.heartFilled;
  } else if (color == Colors.red || color.value == Colors.red.toARGB32()) {
    return AppIcons.exclamation;
  } else if (color == Colors.purple || color.value == Colors.purple.toARGB32()) {
    return AppIcons.bookmarkFilled;
  } else if (color == Colors.blue || color.value == Colors.blue.toARGB32()) {
    return AppIcons.info;
  } else if (color == Colors.cyan || color.value == Colors.cyan.toARGB32()) {
    return AppIcons.drop;
  } else if (color == Colors.green || color.value == Colors.green.toARGB32()) {
    return AppIcons.checkCircle;
  } else if (color == Colors.teal || color.value == Colors.teal.toARGB32()) {
    return AppIcons.leaf;
  }
  return AppIcons.highlight;
}

final highlightsProvider = FutureProvider<List<Highlight>>((ref) async {
  final db = ref.read(databaseProvider);
  return await db.getAllHighlights();
});

final highlightProvider = FutureProvider.family<Highlight?, ({int surahId, int ayahNo})>((ref, params) async {
  final db = ref.read(databaseProvider);
  return await db.getHighlight(params.surahId, params.ayahNo);
});

final highlightsBySurahProvider = FutureProvider.family<List<Highlight>, int>((ref, surahId) async {
  final db = ref.read(databaseProvider);
  return await db.getHighlightsBySurah(surahId);
});

final highlightRefreshProvider = StateProvider<int>((ref) => 0);

Future<void> toggleHighlight(WidgetRef ref, int surahId, int ayahNo, int color) async {
  final db = ref.read(databaseProvider);
  await db.toggleHighlight(surahId, ayahNo, color);
  ref.read(highlightRefreshProvider.notifier).state++;
  ref.invalidate(highlightProvider((surahId: surahId, ayahNo: ayahNo)));
  ref.invalidate(highlightsProvider);
  ref.invalidate(highlightsBySurahProvider(surahId));
}

Future<void> removeHighlight(WidgetRef ref, int surahId, int ayahNo) async {
  final db = ref.read(databaseProvider);
  await db.removeHighlight(surahId, ayahNo);
  ref.read(highlightRefreshProvider.notifier).state++;
  ref.invalidate(highlightProvider((surahId: surahId, ayahNo: ayahNo)));
  ref.invalidate(highlightsProvider);
  ref.invalidate(highlightsBySurahProvider(surahId));
}
