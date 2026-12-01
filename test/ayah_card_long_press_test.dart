import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/providers/highlights_provider.dart';
import 'package:quran_offline/core/providers/notes_provider.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/transliteration_provider.dart';
import 'package:quran_offline/features/reader/ayah_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Only the lookups the card makes on build; everything else is unused here.
class _FakeDatabase implements AppDatabase {
  @override
  Future<Bookmark?> getBookmark(int surahId, int ayahNo) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({'appLanguage': 'en'}));

  testWidgets('long-press on empty card space opens the verse sheet',
      (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(_FakeDatabase()),
          noteProvider.overrideWith((ref, args) async => null),
          highlightProvider.overrideWith((ref, args) async => null),
          ayahTransliterationProvider.overrideWith((ref, args) async => null),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: AyahCard(
                verse: Verse(
                  surahId: 1,
                  ayahNo: 1,
                  page: 1,
                  juz: 1,
                  arabic: 'بِسْمِ',
                  trEn: 'In the name of Allah',
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // The card's left padding: no text or button there.
    final card = tester.getRect(find.byType(AyahCard));
    await tester.longPressAt(Offset(card.left + 6, card.center.dy));
    await tester.pumpAndSettle();

    expect(find.text('Add note'), findsOneWidget);
    expect(find.text('Bookmark'), findsOneWidget);
  });
}
