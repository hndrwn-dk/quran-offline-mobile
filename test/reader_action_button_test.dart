import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:quran_offline/features/reader/widgets/reader_action_button.dart';

import 'helpers/app_icon_finder.dart';

Widget _host(Widget child, {bool reduceMotion = false}) => MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: Scaffold(body: Center(child: child)),
      ),
    );

double _scale(WidgetTester tester) =>
    tester.widget<AnimatedScale>(find.byType(AnimatedScale)).scale;

void main() {
  testWidgets('dips on pointer-down, before release, and fires on tap',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(_host(ReaderActionButton(
      icon: AppIcons.share,
      color: Colors.black,
      onPressed: () => taps++,
    )));

    final gesture =
        await tester.startGesture(tester.getCenter(find.byType(ReaderActionButton)));
    await tester.pump();
    expect(_scale(tester), ReaderActionButton.pressedScale);
    expect(taps, 0);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(_scale(tester), 1);
    expect(taps, 1);
  });

  testWidgets('keeps the old button size and draws a 22dp icon',
      (tester) async {
    await tester.pumpWidget(_host(Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ReaderActionButton(
          icon: AppIcons.note,
          color: Colors.black,
          onPressed: () {},
        ),
        // The button it replaced in the reader card.
        IconButton(
          key: const Key('old'),
          icon: const AppIcon(AppIcons.note, size: 20),
          visualDensity: VisualDensity.compact,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 40, minHeight: 44),
          onPressed: () {},
        ),
      ],
    )));
    expect(
      tester.getSize(find.descendant(
        of: find.byType(ReaderActionButton),
        matching: find.byType(IconButton),
      )),
      tester.getSize(find.byKey(const Key('old'))),
    );
    expect(
      tester.getSize(find.descendant(
        of: find.byType(ReaderActionButton),
        matching: findAppIcon(AppIcons.note),
      )),
      const Size.square(ReaderActionButton.iconSize),
    );
  });

  testWidgets('cross-fades to the new icon', (tester) async {
    Widget button(AppIconData icon) => _host(ReaderActionButton(
          icon: icon,
          color: Colors.black,
          onPressed: () {},
        ));
    await tester.pumpWidget(button(AppIcons.bookmark));
    await tester.pumpWidget(button(AppIcons.bookmarkFilled));
    await tester.pump(const Duration(milliseconds: 60));
    // Mid-transition both are on screen.
    expect(findAppIcon(AppIcons.bookmark), findsOneWidget);
    expect(findAppIcon(AppIcons.bookmarkFilled), findsOneWidget);

    await tester.pumpAndSettle();
    expect(findAppIcon(AppIcons.bookmark), findsNothing);
    expect(findAppIcon(AppIcons.bookmarkFilled), findsOneWidget);
  });

  testWidgets('swaps instantly when the system reduces motion', (tester) async {
    Widget button(AppIconData icon) => _host(
          ReaderActionButton(icon: icon, color: Colors.black, onPressed: () {}),
          reduceMotion: true,
        );
    await tester.pumpWidget(button(AppIcons.play));
    await tester.pumpWidget(button(AppIcons.pause));
    await tester.pump();
    expect(findAppIcon(AppIcons.play), findsNothing);
    expect(findAppIcon(AppIcons.pause), findsOneWidget);
  });
}
