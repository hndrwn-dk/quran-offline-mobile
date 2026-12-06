import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/utils/arabic_search_normalizer.dart';
import 'package:quran_offline/core/utils/font_licenses.dart';
import 'package:quran_offline/features/reader/widgets/ayah_tafsir_panel.dart';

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
