import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/providers/tab_provider.dart';
import 'package:quran_offline/core/widgets/floating_nav_bar.dart';
import 'package:quran_offline/features/home/home_screen.dart';
import 'package:quran_offline/features/search/search_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _height = 800.0;
const _gestureBar = 24.0;
const _keyboard = 300.0;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpHome(WidgetTester tester, int tab) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(400, _height);
    tester.view.padding = const FakeViewPadding(bottom: _gestureBar);
    tester.view.viewPadding = const FakeViewPadding(bottom: _gestureBar);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [currentTabProvider.overrideWith((ref) => tab)],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );
    await tester.pump();
  }

  Future<void> setKeyboard(WidgetTester tester, double height) async {
    tester.view.viewInsets = FakeViewPadding(bottom: height);
    tester.view.padding =
        FakeViewPadding(bottom: height > 0 ? 0 : _gestureBar);
    await tester.pump();
    await tester.pump();
  }

  double contentBottom(WidgetTester tester) {
    final content = find.descendant(
      of: find.byType(FloatingNavBarInset),
      matching: find.byType(Column),
    );
    return tester.getRect(content.first).bottom;
  }

  for (final (name, tab) in [
    ('Read', AppTab.read),
    ('Search', AppTab.search),
  ]) {
    testWidgets('$name content reaches the keyboard, then clears the nav bar',
        (tester) async {
      const closed = _height -
          FloatingNavBar.barHeight -
          FloatingNavBar.bottomMargin -
          _gestureBar;
      await pumpHome(tester, tab);
      expect(contentBottom(tester), closed);

      await setKeyboard(tester, _keyboard);
      expect(find.byType(FloatingNavBar), findsNothing);
      expect(contentBottom(tester), _height - _keyboard);

      await setKeyboard(tester, 0);
      expect(find.byType(FloatingNavBar), findsOneWidget);
      expect(contentBottom(tester), closed);
    });
  }

  testWidgets('opening the keyboard keeps the search field mounted and focused',
      (tester) async {
    await pumpHome(tester, AppTab.search);
    final field = find.descendant(
      of: find.byType(SearchScreen),
      matching: find.byType(EditableText),
    );
    await tester.tap(field);
    await tester.pump();
    final before = tester.state<EditableTextState>(field);

    await setKeyboard(tester, _keyboard);

    expect(tester.state<EditableTextState>(field), same(before));
    expect(before.widget.focusNode.hasFocus, isTrue);
  });
}
