// Reads bundled data assets that are not in this repository; see dart_test.yaml.
// Every view here renders pages from assets/quran/index_pages.json. Without it
// only the first test to load it fails; the rest pass without real pages.
@Tags(['data'])
library;

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/providers/audio_player_provider.dart';
import 'package:quran_offline/core/providers/mushaf_navigation_provider.dart';
import 'package:quran_offline/core/providers/settings_provider.dart';
import 'package:quran_offline/features/reader/widgets/reader_app_bar.dart';
import 'package:quran_offline/core/mushaf/mushaf_page_geometry.dart';
import 'package:quran_offline/core/mushaf/qpc_v2_models.dart';
import 'package:quran_offline/core/widgets/mushaf_page_frame.dart';
import 'package:quran_offline/features/read/widgets/mushaf_page_sheet.dart';
import 'package:quran_offline/features/read/widgets/mushaf_page_view.dart';
import 'package:quran_offline/features/read/widgets/mushaf_turn_stage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A page shaped like a real QPC page: surah banner, bismillah, ayah rows.
QpcV2PageContent _pageContent({int pageNumber = 3, int surahId = 2}) {
  final lines = <QpcV2Line>[
    QpcV2Line(
      lineNumber: 1,
      lineType: 'surah_name',
      isCentered: true,
      surahId: surahId,
    ),
    QpcV2Line(
      lineNumber: 2,
      lineType: 'basmallah',
      isCentered: true,
      surahId: surahId,
    ),
  ];
  var lineNumber = 3;
  for (var ayah = 1; ayah <= 13; ayah++) {
    lines.add(
      QpcV2Line(
        lineNumber: lineNumber++,
        lineType: 'ayah',
        isCentered: false,
        words: [
          QpcV2Word(
            id: ayah,
            surah: surahId,
            ayah: ayah,
            word: 1,
            glyph: 'ﱁﱂﱃ',
            location: '$surahId:$ayah:1',
          ),
        ],
      ),
    );
  }
  return QpcV2PageContent(
    pageNumber: pageNumber,
    lines: lines,
    fontFamily: 'UthmanicHafsV22',
    basmallahFontFamily: 'UthmanicHafsV22',
    bismillahGlyphText: 'ﱁﱂﱃﱄ',
  );
}

/// The page frame itself (the glyph glyph's own FittedBox uses scaleDown).
final Finder _pageFrameBoxes = find.byWidgetPredicate(
  (widget) => widget is FittedBox && widget.fit == BoxFit.contain,
);

void _setViewSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _pumpSpread(
  WidgetTester tester,
  Size size, {
  int leftPage = 4,
  int rightPage = 3,
  List<DisplayFeature> displayFeatures = const [],
}) async {
  _setViewSize(tester, size);
  tester.view.displayFeatures = displayFeatures;
  addTearDown(tester.view.resetDisplayFeatures);
  await tester.pumpWidget(
    ProviderScope(
      child: MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => MushafFramedSheets(
              pages: [leftPage, rightPage],
              legacyVerticalChrome: 6,
              pageBuilder: (pageNo) => MushafPageSheet(
                content: _pageContent(pageNumber: pageNo),
                colorScheme: Theme.of(context).colorScheme,
                ayahKeys: <String, GlobalKey>{},
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('spread rendering', () {
    testWidgets('even page is left, odd page is right', (tester) async {
      await _pumpSpread(tester, const Size(933, 704));

      final left = tester.getRect(find.byKey(const ValueKey<int>(4)));
      final right = tester.getRect(find.byKey(const ValueKey<int>(3)));
      expect(left.left, lessThan(right.left));
      expect(left.right, lessThanOrEqualTo(right.left));
    });

    testWidgets('last spread keeps 604 left and 603 right', (tester) async {
      await _pumpSpread(
        tester,
        const Size(933, 704),
        leftPage: 604,
        rightPage: 603,
      );

      final left = tester.getRect(find.byKey(const ValueKey<int>(604)));
      final right = tester.getRect(find.byKey(const ValueKey<int>(603)));
      expect(left.left, lessThan(right.left));
    });

    testWidgets('both pages share one frame size and scale', (tester) async {
      await _pumpSpread(tester, const Size(933, 704));

      final frames = find.byType(MushafPageFrame);
      expect(frames, findsNWidgets(2));
      final first = tester.getSize(_pageFrameBoxes.at(0));
      final second = tester.getSize(_pageFrameBoxes.at(1));
      expect(first, second);
      expect(first.width / first.height, closeTo(0.65, 0.001));
      expect(
        mushafPageScaleFor(first),
        closeTo(mushafPageScaleFor(second), 1e-9),
      );
    });

    testWidgets('page frames never grow past the window height',
        (tester) async {
      for (final size in const [
        Size(933, 704),
        Size(1024, 768),
        Size(955, 860),
      ]) {
        await _pumpSpread(tester, size);
        final frame = tester.getSize(_pageFrameBoxes.first);
        expect(frame.height, lessThanOrEqualTo(size.height));
        expect(frame.width, lessThanOrEqualTo(size.width / 2));
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('hinge gap keeps text off the crease', (tester) async {
      await _pumpSpread(
        tester,
        const Size(933, 704),
        displayFeatures: const [
          DisplayFeature(
            bounds: Rect.fromLTWH(446.5, 0, 40, 704),
            type: DisplayFeatureType.hinge,
            state: DisplayFeatureState.postureFlat,
          ),
        ],
      );

      final left = tester.getRect(find.byKey(const ValueKey<int>(4)));
      final right = tester.getRect(find.byKey(const ValueKey<int>(3)));
      expect(right.left - left.right, greaterThanOrEqualTo(40));
      expect((left.right + right.left) / 2, closeTo(466.5, 0.01));
    });

    testWidgets('single page keeps the same 0.65 frame on a phone',
        (tester) async {
      _setViewSize(tester, const Size(390, 844));
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => MushafPageSheet(
                  content: _pageContent(pageNumber: 2),
                  colorScheme: Theme.of(context).colorScheme,
                  ayahKeys: <String, GlobalKey>{},
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      final frame = tester.getSize(_pageFrameBoxes);
      expect(frame.width / frame.height, closeTo(0.65, 0.001));
      expect(frame.width, lessThanOrEqualTo(390));
      expect(tester.takeException(), isNull);
    });

    testWidgets('surah banner and bismillah never overflow their slots',
        (tester) async {
      for (final size in const [
        Size(390, 844),
        Size(933, 704),
        Size(1024, 768),
        Size(475, 751),
      ]) {
        await _pumpSpread(tester, size);
        expect(tester.takeException(), isNull);
        // 15 layout rows fit the fixed reference page exactly.
        expect(kMushafPageRowHeight * kMushafPageLineCount,
            closeTo(kMushafPageLayoutHeight, 0.001));
      }
    });
  });

  group('mushaf page view', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        // These cases cover the swipe pager; the turn stage has its own tests.
        'mushafPageTurn': 'slide',
      });
    });

    Future<void> pumpView(
      WidgetTester tester,
      Size size, {
      int initialPage = 1,
    }) async {
      _setViewSize(tester, size);
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(home: MushafPageView(initialPage: initialPage)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
    }

    testWidgets('single page mode keeps the +69 flow path', (tester) async {
      await pumpView(tester, const Size(475, 751), initialPage: 2);

      final body = tester.widget<MushafPageBody>(
        find.byType(MushafPageBody, skipOffstage: false),
      );
      expect(body.framed, isFalse);
    });

    testWidgets('spread mode renders both pages framed', (tester) async {
      await pumpView(tester, const Size(933, 704), initialPage: 1);

      final bodies = tester
          .widgetList<MushafPageBody>(
            find.byType(MushafPageBody, skipOffstage: false),
          )
          .toList();
      expect(bodies.length, 2);
      expect(bodies.every((body) => body.framed), isTrue);
    });

    Future<void> showChrome(WidgetTester tester) async {
      await tester.tapAt(const Offset(466, 352));
      await tester.pump(const Duration(milliseconds: 220));
    }

    testWidgets('spread AppBar shows the localized page pair', (tester) async {
      await pumpView(tester, const Size(933, 704), initialPage: 1);
      expect(find.text('Mushaf · Halaman 1–2'), findsNothing);
      await showChrome(tester);
      expect(find.text('Mushaf · Halaman 1–2'), findsOneWidget);
    });

    testWidgets('two page bodies are laid out on a Fold inner screen',
        (tester) async {
      await pumpView(tester, const Size(933, 704), initialPage: 1);
      expect(
          find.byType(MushafPageBody, skipOffstage: false), findsNWidgets(2));
    });

    testWidgets('single page on the cover screen', (tester) async {
      await pumpView(tester, const Size(475, 751), initialPage: 4);
      expect(find.byType(MushafPageBody, skipOffstage: false), findsOneWidget);
      expect(find.text('Mushaf - Halaman 4'), findsOneWidget);
    });

    testWidgets('fold and unfold keeps the page in view', (tester) async {
      await pumpView(tester, const Size(933, 704), initialPage: 4);

      tester.view.physicalSize = const Size(475, 751);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      // < 600dp keeps the +69 flow path with its AppBar.
      expect(find.text('Mushaf - Halaman 4'), findsOneWidget);

      tester.view.physicalSize = const Size(933, 704);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final bodies = tester
          .widgetList<MushafPageBody>(
            find.byType(MushafPageBody, skipOffstage: false),
          )
          .toList();
      expect(bodies.length, 2);
      expect(bodies.every((body) => body.framed), isTrue);
    });

    // Logged on a Z Fold: the cover's fold as is, and stretched to the inner
    // window's height.
    for (final staleHeight in [751.0, 704.0]) {
      testWidgets(
          'unfolding with the cover fold still reported brings the spread back '
          '(${staleHeight.round()}dp fold)', (tester) async {
        // Galaxy Z Fold, app in the background while unfolding: the inner
        // window arrived together with the cover's fold, and nothing changed
        // after that. The spread (and the Tampilan Mushaf entry) stayed off
        // until the app restarted.
        const innerFold = DisplayFeature(
          bounds: Rect.fromLTWH(466, 0, 0, 704),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureFlat,
        );
        const coverFold = DisplayFeature(
          bounds: Rect.fromLTWH(238, 0, 0, 751),
          type: DisplayFeatureType.fold,
          state: DisplayFeatureState.postureFlat,
        );
        const cutout = DisplayFeature(
          bounds: Rect.fromLTWH(224, 0, 27, 40),
          type: DisplayFeatureType.cutout,
          state: DisplayFeatureState.unknown,
        );
        tester.view.displayFeatures = [innerFold];
        addTearDown(tester.view.resetDisplayFeatures);
        await pumpView(tester, const Size(933, 704), initialPage: 4);

        tester.view.physicalSize = const Size(475, 751);
        tester.view.displayFeatures = [coverFold, cutout];
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(find.text('Mushaf - Halaman 4'), findsOneWidget);
        // Phone-size window: Aa stays, for the page turn.
        expect(find.byType(ReaderTextSettingsAction), findsOneWidget);

        tester.view.physicalSize = const Size(933, 704);
        tester.view.displayFeatures = [
          DisplayFeature(
            bounds: Rect.fromLTWH(238, 0, 0, staleHeight),
            type: DisplayFeatureType.fold,
            state: DisplayFeatureState.postureFlat,
          ),
        ];
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        final bodies = tester
            .widgetList<MushafPageBody>(
              find.byType(MushafPageBody, skipOffstage: false),
            )
            .toList();
        expect(bodies.length, 2);
        expect(bodies.every((body) => body.framed), isTrue);

        await showChrome(tester);
        await tester.pump(const Duration(milliseconds: 50));
        expect(find.text('Mushaf · Halaman 3–4'), findsOneWidget);
        expect(find.byType(ReaderTextSettingsAction), findsOneWidget);
      });
    }

    testWidgets('last read follows spread navigation', (tester) async {
      await pumpView(tester, const Size(933, 704), initialPage: 1);

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 1);

      await tester.drag(find.byType(PageView), const Offset(900, 0));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }

      await showChrome(tester);
      expect(find.text('Mushaf · Halaman 3–4'), findsOneWidget);
      expect(prefs.getInt('last_read_position_id'), 3);
    });

    testWidgets('spread setting off renders one framed page at 933dp',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafTwoPageSpread': false,
        'mushafPageTurn': 'slide',
      });
      await pumpView(tester, const Size(933, 704), initialPage: 4);

      final body = tester.widget<MushafPageBody>(
        find.byType(MushafPageBody, skipOffstage: false),
      );
      expect(body.framed, isTrue);
      await showChrome(tester);
      expect(find.text('Mushaf · Halaman 4'), findsOneWidget);
    });
  });
  group('page turn default', () {
    Future<void> pump(WidgetTester tester, Size size, {String? choice}) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        if (choice != null) 'mushafPageTurn': choice,
      });
      _setViewSize(tester, size);
      await tester.pumpWidget(
        ProviderScope(
          // A fresh scope per pump, so the saved choice is read again.
          key: UniqueKey(),
          child: const MaterialApp(home: MushafPageView(initialPage: 3)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
    }

    MushafTurnStyle? styleOf(WidgetTester tester) {
      final stage = find.byType(MushafTurnStage);
      if (stage.evaluate().isEmpty) return null;
      return tester.widget<MushafTurnStage>(stage).style;
    }

    testWidgets('framed window with no choice turns like a book',
        (tester) async {
      await pump(tester, const Size(933, 704));
      expect(styleOf(tester), MushafTurnStyle.curl);
      expect(find.byType(PageView), findsNothing);
    });

    testWidgets('phone with no choice slides', (tester) async {
      await pump(tester, const Size(390, 844));
      expect(styleOf(tester), isNull);
      expect(find.byType(PageView), findsOneWidget);
    });

    testWidgets('switching to slide keeps the page in view', (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafPageTurn': 'none',
      });
      _setViewSize(tester, const Size(390, 844));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: MushafPageView(initialPage: 3)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(styleOf(tester), MushafTurnStyle.none);

      // Next page with the instant turn (swipe right = next, RTL).
      await tester.drag(find.byType(MushafTurnStage), const Offset(300, 0));
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 4);

      await container
          .read(settingsProvider.notifier)
          .updateMushafPageTurn(MushafPageTurn.slide);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(styleOf(tester), isNull);
      expect(find.text('Mushaf - Halaman 4'), findsOneWidget);
      expect(container.read(mushafVisiblePageProvider), 4);
      final pager = tester.widget<PageView>(find.byType(PageView));
      expect(pager.controller!.page, 3);
    });

    testWidgets('slide on a spread applies the page change once it settles',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafPageTurn': 'slide',
      });
      _setViewSize(tester, const Size(933, 704));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: MushafPageView(initialPage: 3)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(styleOf(tester), isNull);
      expect(container.read(mushafVisiblePageProvider), 3);

      // Past halfway (onPageChanged fires) but the finger is still down.
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(40, 0));
      await gesture.moveBy(const Offset(560, 0));
      await tester.pump();
      final pager = tester.widget<PageView>(find.byType(PageView));
      expect(pager.controller!.page, greaterThan(1.5));
      expect(container.read(mushafVisiblePageProvider), 3);

      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
    });

    testWidgets('a cancelled slide on a spread keeps the page in view',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafPageTurn': 'slide',
      });
      _setViewSize(tester, const Size(933, 704));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: MushafPageView(initialPage: 2)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(container.read(mushafVisiblePageProvider), 2);

      // Past halfway towards 3-4, then back before letting go.
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(40, 0));
      await gesture.moveBy(const Offset(560, 0));
      await tester.pump();
      await gesture.moveBy(const Offset(-600, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 2);
    });

    Future<ProviderContainer> pumpSlideSpread(
      WidgetTester tester, {
      int initialPage = 3,
      int jumpTo = 5,
    }) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafPageTurn': 'slide',
      });
      _setViewSize(tester, const Size(933, 704));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(home: MushafPageView(initialPage: initialPage)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      expect(container.read(mushafVisiblePageProvider), initialPage);
      // A jump to the next spread starts animating.
      container.read(mushafJumpRequestProvider.notifier).state =
          MushafJumpRequest(pageNo: jumpTo, surahId: 2, token: 1);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      return container;
    }

    testWidgets('a drag that takes over a jump saves the page it lands on',
        (tester) async {
      final container = await pumpSlideSpread(tester);
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(40, 0));
      await gesture.moveBy(const Offset(560, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 5);
    });

    testWidgets('pulling a jump back keeps the spread it started from',
        (tester) async {
      final container = await pumpSlideSpread(tester);
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-120, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      final pager = tester.widget<PageView>(find.byType(PageView));
      expect(pager.controller!.page, 1);
      expect(container.read(mushafVisiblePageProvider), 3);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 3);
    });

    testWidgets('pulling a jump back keeps the even page the reader was on',
        (tester) async {
      final container =
          await pumpSlideSpread(tester, initialPage: 4, jumpTo: 7);
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-120, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 4);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 4);
    });

    testWidgets('pulling a jump back keeps the page the reader picked',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'language': 'id',
        'appLanguage': 'id',
        'mushafPageTurn': 'slide',
      });
      _setViewSize(tester, const Size(933, 704));
      final container = ProviderContainer();
      addTearDown(container.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const MaterialApp(home: MushafPageView(initialPage: 3)),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      // Tap an ayah on the left page (4) of the 3-4 spread.
      final page4 = tester
          .widgetList<MushafPageBody>(find.byType(MushafPageBody))
          .firstWhere((body) => body.pageNo == 4);
      page4.onAyahTap!(2, 30);
      await tester.pump();
      expect(container.read(mushafVisiblePageProvider), 4);

      container.read(mushafJumpRequestProvider.notifier).state =
          const MushafJumpRequest(pageNo: 7, surahId: 2, token: 1);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-120, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 4);
    });

    testWidgets('folding while a jump is held back opens the page the reader '
        'was on', (tester) async {
      final container =
          await pumpSlideSpread(tester, initialPage: 4, jumpTo: 7);
      // Past halfway towards 7-8, then back to 3-4, still holding.
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(40, 0));
      await gesture.moveBy(const Offset(560, 0));
      await tester.pump();
      await gesture.moveBy(const Offset(-700, 0));
      await tester.pump();
      tester.view.physicalSize = const Size(475, 751);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      await gesture.up();
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 4);
      final pager = tester.widget<PageView>(find.byType(PageView));
      expect(pager.controller!.page, 3);
    });

    testWidgets('folding while holding a long jump opens where the reader '
        'settled', (tester) async {
      final container =
          await pumpSlideSpread(tester, initialPage: 3, jumpTo: 11);
      // Take over the jump and hold one spread on (5-6).
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(40, 0));
      await gesture.moveBy(const Offset(560, 0));
      await tester.pump();
      tester.view.physicalSize = const Size(475, 751);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      await gesture.up();
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 3);
    });

    testWidgets('pulling a second jump back saves the page the first one '
        'reached', (tester) async {
      final container = await pumpSlideSpread(tester);
      // The first jump (to 5-6) lands untouched; jumps do not save progress.
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 3);

      container.read(mushafJumpRequestProvider.notifier).state =
          const MushafJumpRequest(pageNo: 9, surahId: 2, token: 2);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-120, 0));
      await tester.pump();
      await gesture.up();
      for (var i = 0; i < 15; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
      expect(prefs.getInt('last_read_position_id'), 5);
    });

    testWidgets('folding while a jump is barely held back opens the page '
        'the reader was on', (tester) async {
      final container =
          await pumpSlideSpread(tester, initialPage: 4, jumpTo: 7);
      // A small drag back that never crosses a page threshold.
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-40, 0));
      await tester.pump();
      tester.view.physicalSize = const Size(475, 751);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      await gesture.up();
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 4);
    });

    testWidgets('folding while a second jump is held back saves the page the '
        'first one reached', (tester) async {
      final container = await pumpSlideSpread(tester);
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
      container.read(mushafJumpRequestProvider.notifier).state =
          const MushafJumpRequest(pageNo: 9, surahId: 2, token: 2);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));
      final gesture =
          await tester.startGesture(tester.getCenter(find.byType(PageView)));
      await gesture.moveBy(const Offset(-40, 0));
      await gesture.moveBy(const Offset(-120, 0));
      await tester.pump();
      tester.view.physicalSize = const Size(475, 751);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 40));
      }
      await gesture.up();
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 60));
      }
      expect(container.read(mushafVisiblePageProvider), 5);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('last_read_position_id'), 5);
    });

    testWidgets('an explicit choice applies on every window', (tester) async {
      await pump(tester, const Size(933, 704), choice: 'slide');
      expect(styleOf(tester), isNull);
      await pump(tester, const Size(390, 844), choice: 'curl');
      expect(styleOf(tester), MushafTurnStyle.curl);
      await pump(tester, const Size(390, 844), choice: 'none');
      expect(styleOf(tester), MushafTurnStyle.none);
    });
  });
}
