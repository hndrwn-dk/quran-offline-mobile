import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/providers/juz_surahs_provider.dart';
import 'package:quran_offline/core/providers/page_surahs_provider.dart';
import 'package:quran_offline/core/providers/surah_names_provider.dart';
import 'package:quran_offline/core/providers/tab_provider.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:quran_offline/core/widgets/floating_nav_bar.dart';
import 'package:quran_offline/features/read/juz_list_view.dart';
import 'package:quran_offline/features/read/page_list_view.dart';
import 'package:quran_offline/features/read/read_screen.dart';
import 'package:quran_offline/features/read/surah_list_view.dart';
import 'package:quran_offline/features/read/widgets/read_grouped_surah_card.dart';
import 'package:quran_offline/features/read/widgets/read_surah_list_row.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pixel 8 Pro portrait: 1008x2244 px at 2.8125, 24dp gesture bar.
const _dpr = 2.8125;
const _gestureBarDp = 24.0;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<WidgetRef> pumpBaca(WidgetTester tester) async {
    tester.view.devicePixelRatio = _dpr;
    tester.view.physicalSize = const Size(1008, 2244);
    tester.view.padding =
        const FakeViewPadding(top: 24 * _dpr, bottom: _gestureBarDp * _dpr);
    tester.view.viewPadding =
        const FakeViewPadding(top: 24 * _dpr, bottom: _gestureBarDp * _dpr);
    addTearDown(tester.view.reset);

    late WidgetRef containerRef;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          surahNamesProvider.overrideWith(
            (ref) async => [
              for (var id = 1; id <= 114; id++)
                SurahInfo(
                  id: id,
                  arabicName: '',
                  englishName: 'Surah $id',
                  englishMeaning: 'Meaning $id',
                ),
            ],
          ),
          juzSurahsProvider.overrideWith(
            (ref, juzNo) async => JuzSurahsInfo(
              juzNo: juzNo,
              surahIds: juzNo == 30 ? const [112, 113, 114] : [juzNo],
              surahAyahCounts: const {},
            ),
          ),
          pageSurahsProvider.overrideWith(
            (ref, pageNo) async => PageSurahsInfo(
              pageNo: pageNo,
              surahIds: pageNo == 604 ? const [112, 113, 114] : const [1],
            ),
          ),
        ],
        // Same shell as HomeScreen: the pill is the Scaffold's
        // bottomNavigationBar and the body extends under it.
        child: MaterialApp(
          home: Scaffold(
            extendBody: true,
            body: Consumer(
              builder: (context, ref, _) {
                containerRef = ref;
                return const ReadScreen();
              },
            ),
            bottomNavigationBar: FloatingNavBar(
              selectedIndex: 1,
              onDestinationSelected: (_) {},
              destinations: const [
                FloatingNavDestination(
                  icon: AppIcons.home,
                  selectedIcon: AppIcons.home,
                  label: 'Beranda',
                ),
                FloatingNavDestination(
                  icon: AppIcons.book,
                  selectedIcon: AppIcons.book,
                  label: 'Baca',
                ),
                FloatingNavDestination(
                  icon: AppIcons.search,
                  selectedIcon: AppIcons.search,
                  label: 'Cari',
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    return containerRef;
  }

  /// Jumps [list]'s scroll view to its end (lazy lists grow their extent as
  /// they build, so repeat until it settles).
  Future<void> scrollToEnd(WidgetTester tester, Type list) async {
    final scrollable = find.descendant(
      of: find.byType(list),
      matching: find.byType(Scrollable),
    );
    final position = tester.state<ScrollableState>(scrollable.first).position;
    for (var i = 0; i < 50; i++) {
      final max = position.maxScrollExtent;
      position.jumpTo(max);
      await tester.pump();
      if (position.maxScrollExtent == max) break;
    }
  }

  Future<void> expectLastRowClearsNavBar(
    WidgetTester tester,
    Type list,
  ) async {
    await scrollToEnd(tester, list);
    final lastRow = find.descendant(
      of: find.byType(list),
      matching: find.byWidgetPredicate(
        (w) => w is ReadSurahListRow && w.surahId == 114,
      ),
    );
    expect(lastRow, findsOneWidget, reason: '$list shows surah 114 at the end');
    // The whole rounded card holding the row must clear the pill, not just
    // the row's text.
    final card = find.ancestor(
      of: lastRow,
      matching: find.byWidgetPredicate(
        (w) => w is ReadGroupedSurahCard || w is ReadGroupedSurahTile,
      ),
    );
    expect(card, findsWidgets);
    final cardBottom = tester.getRect(card.first).bottom;
    final navTop =
        tester.getRect(find.byKey(const Key('floating_nav_capsule'))).top;
    expect(
      cardBottom,
      lessThanOrEqualTo(navTop),
      reason: '$list last card ends at $cardBottom, nav pill starts at $navTop',
    );
  }

  testWidgets('Surah list scrolls its last row clear of the nav pill',
      (tester) async {
    await pumpBaca(tester);
    await expectLastRowClearsNavBar(tester, SurahListView);
  });

  testWidgets('Juz list scrolls its last row clear of the nav pill',
      (tester) async {
    final ref = await pumpBaca(tester);
    ref.read(readModeProvider.notifier).state = ReadMode.juz;
    await tester.pump();
    await expectLastRowClearsNavBar(tester, JuzListView);
  });

  testWidgets('Mushaf list scrolls its last row clear of the nav pill',
      (tester) async {
    final ref = await pumpBaca(tester);
    ref.read(readModeProvider.notifier).state = ReadMode.pages;
    await tester.pump();
    await expectLastRowClearsNavBar(tester, PageListView);
  });

  testWidgets('tab inset counts the gesture bar the home Scaffold hides',
      (tester) async {
    await pumpBaca(tester);
    final inset = tester.widget<Padding>(
      find
          .descendant(
            of: find.byType(FloatingNavBarInset),
            matching: find.byType(Padding),
          )
          .first,
    );
    expect(
      (inset.padding as EdgeInsets).bottom,
      FloatingNavBar.barHeight + FloatingNavBar.bottomMargin + _gestureBarDp,
    );
  });
}
