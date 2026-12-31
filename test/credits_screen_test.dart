import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/constants/app_credits.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';
import 'package:quran_offline/core/utils/font_licenses.dart';
import 'package:quran_offline/features/settings/credits_screen.dart';

import 'support/mushaf_real_pages.dart';

void main() {
  final entries = [for (final s in AppCredits.sections) ...s.entries];

  test('every credit has a unique https link', () {
    for (final entry in entries) {
      final uri = Uri.parse(entry.url);
      expect(uri.scheme, 'https', reason: entry.name);
      expect(uri.host, isNotEmpty, reason: entry.name);
    }
    expect(entries.map((e) => e.url).toSet(), hasLength(entries.length));
  });

  test('the IndoPak font is credited to its author with its QUL terms', () {
    // Its licence asks for clear credit wherever the font is bundled.
    final indopak =
        entries.singleWhere((e) => e.name == 'Indopak Nastaleeq font');
    expect(indopak.by, 'Ayman Siddiqui');
    expect(indopak.url,
        'https://qul.tarteel.ai/resources/font/indopak-nastaleeq-font?tab=licence');
  });

  test('every credited OFL font has its licence text bundled', () {
    final ofl = [
      for (final e in entries)
        if (e.license == 'OFL 1.1') e.name,
    ];
    expect(fontLicenseAssets.keys, unorderedEquals(ofl));
    for (final path in fontLicenseAssets.values) {
      expect(File(path).existsSync(), isTrue, reason: path);
    }
  });

  for (final lang in ['id', 'en', 'zh', 'ja', 'ur']) {
    testWidgets('lists every credit without overflow ($lang)', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            settingsProvider.overrideWith(
              (ref) => StaticTestSettings(AppSettings(appLanguage: lang)),
            ),
          ],
          child: MaterialApp(
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.5)),
              child: child!,
            ),
            home: const CreditsScreen(),
          ),
        ),
      );

      final list = find.byType(Scrollable).first;
      final licences =
          AppLocalizations.getSettingsText('credits_licenses_title', lang);
      for (final label in [...entries.map((e) => e.name), licences]) {
        await tester.scrollUntilVisible(
          find.text(label),
          200,
          scrollable: list,
        );
      }
      expect(tester.takeException(), isNull);

      await tester.ensureVisible(find.text(licences));
      await tester.pump();
      await tester.tap(find.text(licences));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(LicensePage), findsOneWidget);
    });
  }
}
