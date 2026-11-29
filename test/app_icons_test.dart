import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';

void main() {
  const icons = <String, AppIconData>{
    'AppIcons.home': AppIcons.home,
    'AppIcons.book': AppIcons.book,
    'AppIcons.search': AppIcons.search,
    'AppIcons.explore': AppIcons.explore,
    'AppIcons.bookmark': AppIcons.bookmark,
    'AppIcons.bookmarkFilled': AppIcons.bookmarkFilled,
    'AppIcons.back': AppIcons.back,
    'AppIcons.arrowBack': AppIcons.arrowBack,
    'AppIcons.arrowForward': AppIcons.arrowForward,
    'AppIcons.chevronRight': AppIcons.chevronRight,
    'AppIcons.chevronDown': AppIcons.chevronDown,
    'AppIcons.external': AppIcons.external,
    'AppIcons.play': AppIcons.play,
    'AppIcons.playFilled': AppIcons.playFilled,
    'AppIcons.pause': AppIcons.pause,
    'AppIcons.previous': AppIcons.previous,
    'AppIcons.next': AppIcons.next,
    'AppIcons.close': AppIcons.close,
    'AppIcons.check': AppIcons.check,
    'AppIcons.plus': AppIcons.plus,
    'AppIcons.minus': AppIcons.minus,
    'AppIcons.highlight': AppIcons.highlight,
    'AppIcons.note': AppIcons.note,
    'AppIcons.pencil': AppIcons.pencil,
    'AppIcons.share': AppIcons.share,
    'AppIcons.copy': AppIcons.copy,
    'AppIcons.download': AppIcons.download,
    'AppIcons.flag': AppIcons.flag,
    'AppIcons.related': AppIcons.related,
    'AppIcons.audioWave': AppIcons.audioWave,
    'AppIcons.menu': AppIcons.menu,
    'AppIcons.settings': AppIcons.settings,
    'AppIcons.heart': AppIcons.heart,
    'AppIcons.heartFilled': AppIcons.heartFilled,
    'AppIcons.hash': AppIcons.hash,
    'AppIcons.list': AppIcons.list,
    'AppIcons.page': AppIcons.page,
    'AppIcons.document': AppIcons.document,
    'AppIcons.searchOff': AppIcons.searchOff,
    'AppIcons.info': AppIcons.info,
    'AppIcons.prayer': AppIcons.prayer,
    'AppIcons.sparkle': AppIcons.sparkle,
    'AppIcons.leaf': AppIcons.leaf,
    'AppIcons.language': AppIcons.language,
    'AppIcons.transliteration': AppIcons.transliteration,
    'AppIcons.translate': AppIcons.translate,
    'AppIcons.tafsir': AppIcons.tafsir,
    'AppIcons.headphones': AppIcons.headphones,
    'AppIcons.bell': AppIcons.bell,
    'AppIcons.clock': AppIcons.clock,
    'AppIcons.palette': AppIcons.palette,
    'AppIcons.star': AppIcons.star,
    'AppIcons.database': AppIcons.database,
    'AppIcons.shield': AppIcons.shield,
    'AppIcons.chevronUp': AppIcons.chevronUp,
    'AppIcons.checkCircle': AppIcons.checkCircle,
    'AppIcons.trash': AppIcons.trash,
    'AppIcons.refresh': AppIcons.refresh,
    'AppIcons.sun': AppIcons.sun,
    'AppIcons.moon': AppIcons.moon,
    'AppIcons.themeAuto': AppIcons.themeAuto,
    'AppIcons.heartPlus': AppIcons.heartPlus,
    'AppIcons.hourglass': AppIcons.hourglass,
    'AppIcons.mountain': AppIcons.mountain,
    'AppIcons.people': AppIcons.people,
    'AppIcons.person': AppIcons.person,
    'AppIcons.lightbulb': AppIcons.lightbulb,
    'AppIcons.waves': AppIcons.waves,
    'AppIcons.mosque': AppIcons.mosque,
    'AppIcons.drop': AppIcons.drop,
    'AppIcons.flame': AppIcons.flame,
    'AppIcons.exclamation': AppIcons.exclamation,
    'AppIcons.grid': AppIcons.grid,
    'AppIcons.sort': AppIcons.sort,
    'AppIcons.filter': AppIcons.filter,
    'AppIcons.bolt': AppIcons.bolt,
    'AppIcons.swap': AppIcons.swap,
    'AppIcons.tap': AppIcons.tap,
    'AppIcons.cloud': AppIcons.cloud,
    'AppIcons.sunset': AppIcons.sunset,
    'AppIcons.camera': AppIcons.camera,
    'AppIcons.graduation': AppIcons.graduation,
  };

  test('every icon parses and stays inside the 24x24 grid', () {
    for (final entry in icons.entries) {
      final bounds = parseSvgPath(entry.value.pathData).getBounds();
      expect(bounds.isEmpty && bounds.width == 0 && bounds.height == 0, isFalse,
          reason: entry.key);
      expect(bounds.left >= -0.5 && bounds.top >= -0.5, isTrue, reason: '${entry.key} $bounds');
      expect(bounds.right <= 24.5 && bounds.bottom <= 24.5, isTrue, reason: '${entry.key} $bounds');
    }
  });

  test('relative arcs and implicit commands parse like absolute ones', () {
    final circle = parseSvgPath('M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14z').getBounds();
    expect(circle.left, closeTo(4, 0.01));
    expect(circle.right, closeTo(18, 0.01));
    expect(circle.top, closeTo(4, 0.01));
    expect(circle.bottom, closeTo(18, 0.01));
    final star = parseSvgPath(AppIcons.star.pathData).getBounds();
    expect(star.top, closeTo(3, 0.01));
    expect(star.left, closeTo(3, 0.01));
  });

  testWidgets('AppIcon takes size and colour from IconTheme', (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: IconTheme(
        data: IconThemeData(size: 30, color: Color(0xFF123456)),
        child: Center(child: AppIcon(AppIcons.home)),
      ),
    ));
    expect(tester.getSize(find.byType(AppIcon)), const Size(30, 30));
  });

  testWidgets('AppIcon keeps its size and centres under tight constraints', (tester) async {
    await tester.pumpWidget(const Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: SizedBox.square(
          dimension: 36,
          child: AppIcon(AppIcons.search, size: 20),
        ),
      ),
    ));
    final paint = find.descendant(
      of: find.byType(AppIcon),
      matching: find.byType(CustomPaint),
    );
    expect(tester.getSize(paint), const Size(20, 20));
    expect(tester.getCenter(paint), tester.getCenter(find.byType(AppIcon)));
  });
}
