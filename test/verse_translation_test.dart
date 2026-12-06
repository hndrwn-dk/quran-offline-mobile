import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/database/database.dart';
import 'package:quran_offline/core/tafsir/tafsir_config.dart';
import 'package:quran_offline/core/utils/bismillah.dart';
import 'package:quran_offline/core/utils/verse_translation.dart';
import 'package:quran_offline/features/library/widgets/library_item_card.dart';

const _verse = Verse(
  surahId: 1,
  ayahNo: 1,
  page: 1,
  juz: 1,
  arabic: 'بِسْمِ',
  trEn: 'en',
  trId: 'id',
  trZh: 'zh',
  trJa: 'ja',
  trUr: 'ur',
);

void main() {
  group('VerseTranslation.of', () {
    test('returns the column for every offered language', () {
      for (final code in VerseTranslation.codes) {
        expect(VerseTranslation.of(_verse, code), code);
      }
    });

    test('offers Urdu after the existing four', () {
      expect(VerseTranslation.codes, ['id', 'en', 'zh', 'ja', 'ur']);
    });

    test('unknown codes fall back to English, not Indonesian', () {
      expect(VerseTranslation.of(_verse, 'fr'), 'en');
    });

    test('orFallback uses English when the language is missing', () {
      const noUrdu = Verse(
        surahId: 1,
        ayahNo: 1,
        page: 1,
        juz: 1,
        arabic: 'x',
        trEn: 'en',
        trId: 'id',
      );
      expect(VerseTranslation.orFallback(noUrdu, 'ur'), 'en');
    });
  });

  group('direction', () {
    test('only Urdu is right-to-left', () {
      expect(VerseTranslation.isRtl('ur'), isTrue);
      for (final code in ['id', 'en', 'zh', 'ja']) {
        expect(VerseTranslation.isRtl(code), isFalse);
        expect(VerseTranslation.style(code, null), isNull);
      }
      expect(VerseTranslation.style('ur', null)?.locale, const Locale('ur'));
    });

    test('Urdu reading text uses the bundled Nastaliq font', () {
      const base = TextStyle(fontSize: 18, fontFamily: 'Roboto', height: 1.5);
      final urdu = VerseTranslation.style('ur', base)!;
      expect(urdu.fontFamily, 'NotoNastaliqUrdu');
      expect(urdu.fontSize, 18);
      expect(urdu.height, 2.4);
      for (final code in ['id', 'en', 'zh', 'ja']) {
        expect(VerseTranslation.style(code, base), same(base));
      }
    });

    test('the Nastaliq font and its licence are bundled and declared', () {
      const path = 'assets/fonts/noto_nastaliq_urdu/NotoNastaliqUrdu.ttf';
      expect(File(path).existsSync(), isTrue);
      expect(
        File('assets/fonts/noto_nastaliq_urdu/OFL.txt').existsSync(),
        isTrue,
      );
      final pubspec = File('pubspec.yaml').readAsStringSync();
      expect(pubspec, contains('family: NotoNastaliqUrdu'));
      expect(pubspec, contains('asset: $path'));
    });

    test('looksRtl follows the first strong character', () {
      expect(VerseTranslation.looksRtl('شروع کرتا ہوں'), isTrue);
      expect(VerseTranslation.looksRtl('"(شروع)'), isTrue);
      expect(VerseTranslation.looksRtl('In the name'), isFalse);
      expect(VerseTranslation.looksRtl('QS 1:1 شروع'), isFalse);
      expect(VerseTranslation.looksRtl('慈悲'), isFalse);
      expect(VerseTranslation.looksRtl('123'), isFalse);
    });
  });

  test('Urdu readers get the Urdu tafsir (As-Saadi)', () {
    expect(TafsirConfig.tafsirLanguageFor('ur'), 'ur');
    expect(
      TafsirConfig.assetPathForLanguage('ur'),
      'assets/tafsir/ur_as_saadi.sqlite',
    );
  });

  test('Bismillah has an Urdu line; unknown languages get English', () {
    expect(Bismillah.getTranslation('ur'), Bismillah.urdu);
    expect(Bismillah.getTranslation('fr'), Bismillah.english);
  });

  testWidgets('library card lays an Urdu translation out right-to-left',
      (tester) async {
    Future<void> pump(String lang) => tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: LibraryItemCard(
                surahId: 1,
                surahName: 'Al-Fatihah',
                ayahNo: 1,
                onTap: () {},
                translation: 'شروع',
                translationLanguage: lang,
              ),
            ),
          ),
        );

    await pump('ur');
    expect(
      Directionality.of(tester.element(find.text('شروع'))),
      TextDirection.rtl,
    );

    await pump('en');
    expect(
      Directionality.of(tester.element(find.text('شروع'))),
      TextDirection.ltr,
    );
  });

  test('no screen reads a translation column directly', () {
    final direct = RegExp(r'\.tr(En|Id|Zh|Ja|Ur)\b');
    final offenders = <String>[];
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      final path = entity.path.replaceAll('\\', '/');
      if (path.endsWith('.g.dart') ||
          path.endsWith('core/utils/verse_translation.dart') ||
          path.endsWith('core/database/database.dart')) {
        continue;
      }
      final lines = entity.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (direct.hasMatch(lines[i])) offenders.add('$path:${i + 1}');
      }
    }
    expect(
      offenders,
      isEmpty,
      reason: 'Use VerseTranslation.of so every language (Urdu too) is covered',
    );
  });
}
