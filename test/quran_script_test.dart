import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/constants/quran_fonts.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/database/importer.dart';
import 'package:quran_offline/core/providers/highlights_provider.dart';
import 'package:quran_offline/core/providers/notes_provider.dart';
import 'package:quran_offline/core/providers/reader_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/providers/transliteration_provider.dart';
import 'package:quran_offline/core/share/verse_share_content.dart';
import 'package:quran_offline/core/utils/bismillah.dart';
import 'package:quran_offline/core/utils/quran_script_text.dart';
import 'package:quran_offline/core/widgets/quran_arabic_text.dart';
import 'package:quran_offline/features/reader/ayah_card.dart';
import 'package:quran_offline/features/reader/text_settings_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _uthmani = 'ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ';
// 1:2 as in the IndoPak data, plus one private-use mark of the IndoPak font.
const _indopak = 'اَلْحَمْدُ لِلّٰهِ رَبِّ الْعٰلَمِیْنَ  ۟ۙ';

const _verse = Verse(
  surahId: 1,
  ayahNo: 2,
  page: 1,
  juz: 1,
  arabic: _uthmani,
  arabicIndopak: _indopak,
  trEn: 'All praise is for Allah',
);

class _FakeDatabase implements AppDatabase {
  @override
  Future<Bookmark?> getBookmark(int surahId, int ayahNo) async => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The font's ayah-end circles: U+F500 plus the ayah number (1 to 286).
/// Other private-use marks are drawn on letters and may end an ayah.
final _ayahCircle = RegExp(r'[\uF501-\uF61E]');

/// A space followed only by marks (combining, small waw or yeh) at the
/// very end of an ayah.
final _detachedEndMarks = RegExp(r' [\p{Mn}\u06E5\u06E6]+$', unicode: true);

void main() {
  group('QuranScriptText', () {
    test('Uthmani keeps the stored text and the default face', () {
      final s = QuranScriptText.of(_verse, QuranScript.uthmani);
      expect(s.text, _uthmani);
      expect(s.isIndopak, isFalse);
      expect(s.fontFamily, isNull);
      expect(s.fontSize(30), 30);
      expect(s.lineHeight(1.7), 1.7);
    });

    test('IndoPak picks its text, its face, and never a smaller size', () {
      final s = QuranScriptText.of(_verse, QuranScript.indopak);
      expect(s.text, _indopak);
      expect(s.fontFamily, QuranFonts.indopakNastaleeq);
      for (final size in [16.0, 30.0, 48.0]) {
        expect(s.fontSize(size), greaterThanOrEqualTo(size));
      }
      expect(s.lineHeight(1.7), QuranScriptText.indopakLineHeight);
    });

    test('IndoPak without data falls back to Uthmani text and face', () {
      final verse = _verse.copyWith(arabicIndopak: const Value(null));
      final s = QuranScriptText.of(verse, QuranScript.indopak);
      expect(s.text, _uthmani);
      expect(s.fontFamily, isNull);
      expect(s.fontSize(30), 30);
    });

    test('plain text drops the font-only private-use marks', () {
      final s = QuranScriptText.of(_verse, QuranScript.indopak);
      expect(s.plain, isNot(contains('')));
      expect(s.plain, isNot(contains('  ')));
      expect(s.plain, startsWith('اَلْحَمْدُ'));
      expect(QuranScriptText.stripPrivateUse(_uthmani), _uthmani);
    });

    test('Bismillah follows the script', () {
      expect(QuranScriptText.bismillah(QuranScript.uthmani).text,
          Bismillah.arabic);
      final ip = QuranScriptText.bismillah(QuranScript.indopak);
      expect(ip.text, QuranScriptText.indopakBismillah);
      expect(ip.fontFamily, QuranFonts.indopakNastaleeq);
    });
  });

  group('setting', () {
    test('defaults to Uthmani and survives JSON', () {
      expect(AppSettings().quranScript, QuranScript.uthmani);
      final json = AppSettings(quranScript: QuranScript.indopak).toJson();
      expect(AppSettings.fromJson(json).quranScript, QuranScript.indopak);
      expect(AppSettings.fromJson({'quranScript': 'bogus'}).quranScript,
          QuranScript.uthmani);
    });

    test('is saved and read back after a restart', () async {
      SharedPreferences.setMockInitialValues({});
      final notifier = SettingsNotifier();
      await notifier.updateQuranScript(QuranScript.indopak);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('quranScript'), 'indopak');

      final reloaded = SettingsNotifier();
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
      expect(reloaded.state.quranScript, QuranScript.indopak);
    });
  });

  test('share text uses the IndoPak text without private-use marks', () {
    final content = VerseShareContent.from(
      verse: _verse,
      surahName: 'Al-Fatihah',
      settings: AppSettings(quranScript: QuranScript.indopak),
    );
    expect(content.arabic.isIndopak, isTrue);
    expect(content.buildShareCaption(), contains('اَلْحَمْدُ'));
    expect(content.buildShareCaption(), isNot(contains('')));
  });

  test('the Mushaf shares Uthmani even when the reader uses IndoPak', () {
    final content = VerseShareContent.from(
      verse: _verse,
      surahName: 'Al-Fatihah',
      settings: AppSettings(quranScript: QuranScript.indopak),
      script: QuranScript.uthmani,
    );
    expect(content.arabic.isIndopak, isFalse);
    expect(content.plainArabic, _uthmani);
  });

  test('importer reads the IndoPak rows of its surah only', () {
    final raw = jsonEncode([
      {'s': 1, 'a': 1, 'ip': ' بِسْمِ '},
      {'s': 1, 'a': 2, 'ip': ''},
      {'s': 2, 'a': 1, 'ip': 'الٓمّٓ'},
    ]);
    expect(DataImporter.parseIndopakSurah(raw, 1), {1: 'بِسْمِ'});
  });

  test('bundled IndoPak data covers every ayah without end circles', () {
    final dir = Directory('assets/quran/indopak');
    if (!dir.existsSync()) {
      markTestSkipped('assets/quran/indopak missing (release data)');
      return;
    }
    var total = 0;
    for (var s = 1; s <= 114; s++) {
      final file = File('${dir.path}/s${s.toString().padLeft(3, '0')}.json');
      final rows = jsonDecode(file.readAsStringSync()) as List<dynamic>;
      for (final (i, row) in rows.indexed) {
        final map = row as Map<String, dynamic>;
        final text = map['ip'] as String;
        expect(map['s'], s);
        expect(map['a'], i + 1);
        expect(text.trim(), isNotEmpty, reason: '$s:${i + 1}');
        expect(_ayahCircle.hasMatch(text[text.length - 1]), isFalse,
            reason: '$s:${i + 1} still ends with an ayah circle');
        expect(text, isNot(contains('◌')), reason: '$s:${i + 1}');
        // Ayah-end pause marks sit on the last word, not after a space.
        expect(_detachedEndMarks.hasMatch(text), isFalse,
            reason: '$s:${i + 1} has a pause mark hanging after a space');
        total++;
      }
    }
    expect(total, 6236);
  }, tags: 'data');

  group('widgets', () {
    Widget host(Widget child) => ProviderScope(
          overrides: [
            databaseProvider.overrideWithValue(_FakeDatabase()),
            noteProvider.overrideWith((ref, args) async => null),
            highlightProvider.overrideWith((ref, args) async => null),
            ayahTransliterationProvider.overrideWith((ref, args) async => null),
          ],
          child: MaterialApp(home: Scaffold(body: child)),
        );

    Text arabicText(WidgetTester tester, String text) {
      final finder = find.byWidgetPredicate(
        (w) => w is SelectableText && w.data == text,
      );
      expect(finder, findsOneWidget);
      final w = tester.widget<SelectableText>(finder);
      return Text(w.data!, style: w.style);
    }

    testWidgets('AyahCard draws IndoPak with its face, larger than Uthmani',
        (tester) async {
      SharedPreferences.setMockInitialValues(
          {'appLanguage': 'en', 'arabicFontSize': 30.0});
      await tester.pumpWidget(
          host(const SingleChildScrollView(child: AyahCard(verse: _verse))));
      await tester.pumpAndSettle();
      final uthmani = arabicText(tester, _uthmani).style!;
      expect(uthmani.fontFamily, QuranFonts.digitalKhattV2);
      expect(uthmani.fontSize, closeTo(34.5, 0.01));

      SharedPreferences.setMockInitialValues({
        'appLanguage': 'en',
        'arabicFontSize': 30.0,
        'quranScript': 'indopak',
      });
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(
          host(const SingleChildScrollView(child: AyahCard(verse: _verse))));
      await tester.pumpAndSettle();
      final indopak = arabicText(tester, _indopak).style!;
      expect(indopak.fontFamily, QuranFonts.indopakNastaleeq);
      expect(indopak.fontSize, greaterThanOrEqualTo(uthmani.fontSize!));
      expect(find.text(_uthmani), findsNothing);
    });

    testWidgets('Aa sheet saves the IndoPak choice on Apply', (tester) async {
      SharedPreferences.setMockInitialValues({'appLanguage': 'en'});
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.6;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(host(const TextSettingsDialog()));
      await tester.pumpAndSettle();

      expect(find.text('Arabic script'), findsOneWidget);
      await tester.tap(find.byKey(const Key('script_option_indopak')));
      await tester.pump();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('quranScript'), 'indopak');
    });

    testWidgets('copying selected IndoPak text leaves out private-use marks',
        (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));

      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: QuranArabicText(
            arabic: _indopak,
            fontSize: 24,
            fontFamily: QuranFonts.indopakNastaleeq,
          ),
        ),
      ));
      final state =
          tester.state<EditableTextState>(find.byType(EditableText));
      state.userUpdateTextEditingValue(
        state.textEditingValue.copyWith(
          selection: const TextSelection(
              baseOffset: 0, extentOffset: _indopak.length),
        ),
        SelectionChangedCause.toolbar,
      );
      await QuranArabicText.copySelection(state);

      expect(copied, isNotNull);
      expect(copied, contains('اَلْحَمْدُ'));
      expect(RegExp(r'[\uE000-\uF8FF]').hasMatch(copied!), isFalse);
      expect(copied, QuranScriptText.stripPrivateUse(_indopak));
    });

    testWidgets('sharing selected IndoPak text leaves out private-use marks',
        (tester) async {
      const channel = MethodChannel('dev.fluttercommunity.plus/share');
      String? shared;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel,
          (call) async {
        if (call.method == 'share') {
          shared = (call.arguments as Map)['text'] as String?;
        }
        return 'dev.fluttercommunity.plus/share/unavailable';
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null));

      await tester.pumpWidget(const MaterialApp(
        home: Scaffold(
          body: QuranArabicText(
            arabic: _indopak,
            fontSize: 24,
            fontFamily: QuranFonts.indopakNastaleeq,
          ),
        ),
      ));
      final state =
          tester.state<EditableTextState>(find.byType(EditableText));
      state.userUpdateTextEditingValue(
        state.textEditingValue.copyWith(
          selection: const TextSelection(
              baseOffset: 0, extentOffset: _indopak.length),
        ),
        SelectionChangedCause.toolbar,
      );
      await QuranArabicText.shareSelection(state);

      expect(shared, QuranScriptText.stripPrivateUse(_indopak));
      expect(RegExp(r'[\uE000-\uF8FF]').hasMatch(shared!), isFalse);
    });
  });
}
