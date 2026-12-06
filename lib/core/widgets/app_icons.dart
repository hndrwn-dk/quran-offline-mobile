import 'package:flutter/widgets.dart';

/// One line icon from the app's icon set: SVG path data on a 24x24 grid,
/// drawn as a 1.8 stroke with round caps and joins (or filled).
@immutable
class AppIconData {
  const AppIconData(this.pathData, {this.filled = false});

  /// SVG path data (`d` attribute) in a 24x24 view box.
  final String pathData;

  /// Fill the shape instead of stroking it.
  final bool filled;

  /// The same shape, filled (for example a saved bookmark).
  AppIconData get asFilled => AppIconData(pathData, filled: true);

  @override
  bool operator ==(Object other) =>
      other is AppIconData &&
      other.pathData == pathData &&
      other.filled == filled;

  @override
  int get hashCode => Object.hash(pathData, filled);
}

/// The approved icon set, shared by every screen.
abstract final class AppIcons {
  // Navigation.
  static const home =
      AppIconData('M3 11l9-8 9 8v9a1 1 0 0 1-1 1h-5v-6H9v6H4a1 1 0 0 1-1-1z');
  static const book = AppIconData(
    'M12 6c-2-1.5-5-2-9-2v14c4 0 7 .5 9 2 2-1.5 5-2 9-2V4c-4 0-7 .5-9 2zM12 6v14',
  );
  static const search = AppIconData('M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM20 20l-4-4');
  static const explore = AppIconData(
    'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM15.5 8.5l-2 5-5 2 2-5z',
  );
  static const bookmark = AppIconData('M6 4h12v17l-6-4-6 4z');
  static const bookmarkFilled = AppIconData('M6 4h12v17l-6-4-6 4z', filled: true);

  // Arrows and chevrons.
  static const back = AppIconData('M15 6l-6 6 6 6');
  static const arrowBack = AppIconData('M19 12H5M11 6l-6 6 6 6');
  static const arrowForward = AppIconData('M5 12h14M13 6l6 6-6 6');
  static const chevronRight = AppIconData('M9 6l6 6-6 6');
  static const chevronDown = AppIconData('M6 9l6 6 6-6');
  static const external = AppIconData('M14 5h5v5M19 5l-8 8M11 7H6v11h11v-5');

  // Actions.
  static const play = AppIconData('M8 5l11 7-11 7z');
  static const playFilled = AppIconData('M8 5l11 7-11 7z', filled: true);
  static const pause = AppIconData('M8 5v14M16 5v14');
  static const previous =
      AppIconData('M19 5L9 12l10 7zM5 5h2v14H5z', filled: true);
  static const next = AppIconData('M5 5l10 7-10 7zM17 5h2v14h-2z', filled: true);
  static const close = AppIconData('M6 6l12 12M18 6L6 18');
  static const check = AppIconData('M5 12l5 5 9-10');
  static const plus = AppIconData('M12 5v14M5 12h14');
  static const minus = AppIconData('M5 12h14');
  static const highlight = AppIconData('M4 20h6M14 4l6 6-9 9H7v-4z');
  static const note = AppIconData('M5 4h14v11l-5 5H5zM14 20v-5h5M8 9h8M8 13h4');
  static const pencil = AppIconData('M4 20h4L19 9l-4-4L4 16z');
  static const share = AppIconData('M12 15V4M8 8l4-4 4 4M5 13v6h14v-6');
  static const copy = AppIconData('M9 9h11v11H9zM5 15V4h11');
  static const download = AppIconData('M12 4v11M8 11l4 4 4-4M5 20h14');
  static const flag = AppIconData('M5 21V4h12l-2 4 2 4H5');
  static const related = AppIconData(
    'M12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6zM5 4a2 2 0 1 0 0 4 2 2 0 0 0 0-4z'
    // The mockup leaves the lower circle open; it is closed and joined here.
    'M19 4a2 2 0 1 0 0 4 2 2 0 0 0 0-4zM12 18a2 2 0 1 0 0 4 2 2 0 0 0 0-4zM12 15v3'
    'M6.5 7.5l3.5 2.5M17.5 7.5L14 10',
  );
  static const audioWave = AppIconData('M4 10v4M8 6v12M12 9v6M16 4v16M20 10v4');
  static const menu = AppIconData('M4 7h16M4 12h16M4 17h16');
  /// A gear (eight teeth around a hub). It used to be rays around a circle,
  /// which read as a sun or a brightness control rather than settings.
  static const settings = AppIconData(
    'M10.2 4.9L10.4 2.6L13.6 2.6L13.8 4.9L15.7 5.7L17.5 4.2L19.8 6.5L18.3 8.3'
    'L19.1 10.2L21.4 10.4L21.4 13.6L19.1 13.8L18.3 15.7L19.8 17.5L17.5 19.8'
    'L15.7 18.3L13.8 19.1L13.6 21.4L10.4 21.4L10.2 19.1L8.3 18.3L6.5 19.8'
    'L4.2 17.5L5.7 15.7L4.9 13.8L2.6 13.6L2.6 10.4L4.9 10.2L5.7 8.3L4.2 6.5'
    'L6.5 4.2L8.3 5.7z'
    'M12 9a3 3 0 1 0 0 6 3 3 0 0 0 0-6z',
  );
  static const heart = AppIconData(
    'M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10z',
  );
  static const heartFilled = AppIconData(
    'M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10z',
    filled: true,
  );
  static const hash = AppIconData('M9 4L7 20M17 4l-2 16M4 9h17M3 15h17');
  static const list = AppIconData('M5 6h14M5 12h14M5 18h9');
  static const page = AppIconData('M6 3h9l4 4v14H6zM14 3v5h5');
  static const document = AppIconData('M6 3h9l4 4v14H6zM14 3v5h5M9 13h6M9 17h6');
  static const searchOff = AppIconData(
    'M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM20 20l-4-4M8.5 8.5l5 5M13.5 8.5l-5 5',
  );
  static const info = AppIconData('M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 11v6M12 7.5v.5');

  // Explore topics.
  static const prayer = AppIconData('M7 21v-6l-3-5 3-1 2 4h6l2-4 3 1-3 5v6M12 3v6');
  static const sparkle = AppIconData('M12 3l2 6 6 2-6 2-2 6-2-6-6-2 6-2z');
  static const leaf = AppIconData(
    'M12 21V10M12 10c0-4 3-6 7-6 0 4-3 6-7 6zM12 14c0-3-2-5-6-5 0 3 2 5 6 5z',
  );

  // Settings and About.
  static const language = AppIconData(
    'M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM3 12h18M12 3c3 3 3 15 0 18M12 3c-3 3-3 15 0 18',
  );
  static const transliteration = AppIconData(
    'M3 7V5h12v2M9 5v14M7 19h4M14 13v-1.5h7V13M17.5 11.5V19M16 19h3',
  );
  static const translate = AppIconData(
    'M4 6h9M8.5 4v2M6 6c0 4 3 7 6 8M11 6c0 4-3 8-7 9M13 20l4-9 4 9M14.5 17h5',
  );
  static const tafsir = AppIconData('M6 3h12v18H6zM9 8h6M9 12h6');
  static const headphones = AppIconData(
    'M4 14v-2a8 8 0 0 1 16 0v2M4 14h3v6H5a1 1 0 0 1-1-1zM20 14h-3v6h2a1 1 0 0 0 1-1z',
  );
  static const bell = AppIconData('M6 17V11a6 6 0 0 1 12 0v6l2 2H4zM10 21h4');
  static const clock = AppIconData('M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 7v5l3 2');
  static const palette = AppIconData(
    'M12 3a9 9 0 1 0 0 18c1.5 0 2-1 2-2s-.5-1.5.5-2.5S17 16 18.5 16'
    'A2.5 2.5 0 0 0 21 13.5C21 7.5 17 3 12 3zM7.5 11v.01M10 7.5v.01M14.5 7.5v.01',
  );
  static const star = AppIconData(
    'M12 3l2.7 5.8 6.3.8-4.6 4.4 1.2 6.3L12 17.3 6.4 20.3l1.2-6.3L3 9.6l6.3-.8z',
  );
  static const database = AppIconData(
    'M5 6c0-1.7 3-3 7-3s7 1.3 7 3-3 3-7 3-7-1.3-7-3zM5 6v12c0 1.7 3 3 7 3s7-1.3 7-3V6'
    'M5 12c0 1.7 3 3 7 3s7-1.3 7-3',
  );
  static const shield = AppIconData('M12 3l7 3v6c0 4.5-3 7.5-7 9-4-1.5-7-4.5-7-9V6z');
  // Same style, for actions the mockups do not draw.
  static const chevronUp = AppIconData('M6 15l6-6 6 6');
  static const checkCircle =
      AppIconData('M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM8 12l3 3 5-6');
  static const trash =
      AppIconData('M4 7h16M10 11v6M14 11v6M6 7l1 13h10l1-13M9 7V4h6v3');
  static const refresh = AppIconData(
    'M4 12a8 8 0 0 1 14-5.3M20 4v4h-4M20 12a8 8 0 0 1-14 5.3M4 20v-4h4',
  );
  static const sun = AppIconData(
    'M12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM12 2v2M12 20v2M2 12h2M20 12h2'
    'M4.9 4.9l1.4 1.4M17.7 17.7l1.4 1.4M4.9 19.1l1.4-1.4M17.7 6.3l1.4-1.4',
  );
  static const moon =
      AppIconData('M10.7 4.1A8 8 0 1 0 19.7 14.2 7 7 0 0 1 10.7 4.1z');
  static const themeAuto =
      AppIconData('M12 3a9 9 0 1 0 0 18 9 9 0 0 0 0-18zM12 3v18');
  static const heartPlus = AppIconData(
    'M12 20s-7-4.5-7-10a4 4 0 0 1 7-2.5A4 4 0 0 1 19 10c0 5.5-7 10-7 10zM12 9v5M9.5 11.5h5',
  );
  static const hourglass = AppIconData(
    'M7 3h10M7 21h10M8 3c0 5 8 5 8 9s-8 4-8 9M16 3c0 5-8 5-8 9s8 4 8 9',
  );
  static const mountain = AppIconData('M3 20l6-10 4 6 3-4 5 8z');
  static const people = AppIconData(
    'M9 11a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM3 20c0-3.3 2.7-6 6-6s6 2.7 6 6'
    'M16 11a2.5 2.5 0 1 0 0-5M18 14c2 .5 3 2.5 3 6',
  );
  static const person =
      AppIconData('M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8zM4 21c0-4.4 3.6-8 8-8s8 3.6 8 8');
  static const lightbulb = AppIconData(
    'M9 18h6M10 21h4M12 3a6 6 0 0 0-3.5 10.9c.6.5 1 1.2 1 2.1h5c0-.9.4-1.6 1-2.1A6 6 0 0 0 12 3z',
  );
  static const waves = AppIconData(
    'M3 10c2-2 4-2 6 0s4 2 6 0 4-2 6 0M3 16c2-2 4-2 6 0s4 2 6 0 4-2 6 0',
  );
  static const mosque = AppIconData('M4 21V11l8-6 8 6v10zM9 21v-5a3 3 0 0 1 6 0v5');
  static const drop = AppIconData('M12 3s6 7 6 11a6 6 0 0 1-12 0c0-4 6-11 6-11z');
  static const flame = AppIconData(
    'M12 3c1 4 5 5 5 10a5 5 0 0 1-10 0c0-3 2-4 2-6 2 1 3 3 3 3s1-3 0-7z',
  );
  static const exclamation = AppIconData('M12 5v10M12 19v.5');
  static const grid = AppIconData('M4 4h7v7H4zM13 4h7v7h-7zM4 13h7v7H4zM13 13h7v7h-7z');
  static const sort = AppIconData('M4 7h16M7 12h10M10 17h4');
  static const filter = AppIconData('M4 5h16l-6 8v6l-4-2v-4z');
  static const bolt = AppIconData('M13 3L5 14h6l-1 7 8-11h-6z');
  static const swap = AppIconData('M4 8h14M14 4l4 4-4 4M20 16H6M10 12l-4 4 4 4');
  static const tap = AppIconData(
    'M9 11V5a1.5 1.5 0 0 1 3 0v5M12 10V8.5a1.5 1.5 0 0 1 3 0V11M15 10.5a1.5 1.5 0 0 1 3 0V15'
    'c0 3-2 6-6 6-2.5 0-4-1-5.5-3L4 14.5a1.5 1.5 0 0 1 2.3-1.9L9 15V11',
  );
  static const cloud = AppIconData('M7 18h10a4 4 0 0 0 .5-8A6 6 0 0 0 6 11a3.5 3.5 0 0 0 1 7z');
  static const sunset = AppIconData(
    'M3 18h18M7 18a5 5 0 0 1 10 0M12 4v4M5 10l1.5 1.5M19 10l-1.5 1.5M8 22h8',
  );
  static const camera = AppIconData(
    'M4 8h4l2-3h4l2 3h4v11H4zM12 17a3.5 3.5 0 1 0 0-7 3.5 3.5 0 0 0 0 7z',
  );
  static const graduation =
      AppIconData('M2 9l10-5 10 5-10 5zM6 11v5c3 2 9 2 12 0v-5M22 9v6');
}

/// Draws an [AppIconData]. Size and colour default to the ambient
/// [IconTheme], so it can stand in for [Icon].
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    this.size,
    this.color,
    this.semanticLabel,
  });

  final AppIconData icon;
  final double? size;
  final Color? color;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    final iconSize = size ?? theme.size ?? 24;
    final baseColor = color ?? theme.color ?? const Color(0xFF000000);
    final opacity = theme.opacity ?? 1;
    final paintColor =
        opacity < 1 ? baseColor.withValues(alpha: baseColor.a * opacity) : baseColor;

    // Like Icon: the box may be forced larger by tight constraints, but the
    // drawing keeps its own size and sits in the centre.
    Widget result = SizedBox.square(
      dimension: iconSize,
      child: Center(
        child: SizedBox.square(
          dimension: iconSize,
          child: CustomPaint(
            painter: _AppIconPainter(icon, paintColor),
          ),
        ),
      ),
    );
    if (semanticLabel != null) {
      result = Semantics(label: semanticLabel, child: result);
    } else {
      result = ExcludeSemantics(child: result);
    }
    return result;
  }
}

class _AppIconPainter extends CustomPainter {
  _AppIconPainter(this.icon, this.color);

  final AppIconData icon;
  final Color color;

  static final Map<String, Path> _cache = {};

  @override
  void paint(Canvas canvas, Size size) {
    final path = _cache.putIfAbsent(icon.pathData, () => parseSvgPath(icon.pathData));
    final scale = size.shortestSide / 24;
    canvas.save();
    canvas.scale(scale);
    final paint = Paint()
      ..color = color
      ..isAntiAlias = true;
    if (icon.filled) {
      paint.style = PaintingStyle.fill;
    } else {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
    }
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AppIconPainter old) => old.icon != icon || old.color != color;
}

/// Parses SVG path data (M L H V C S Q T A Z, absolute and relative).
@visibleForTesting
Path parseSvgPath(String data) {
  final tokens = _tokenize(data);
  final path = Path();
  var i = 0;
  var cmd = '';
  double cx = 0, cy = 0; // current point
  double sx = 0, sy = 0; // subpath start
  double? lcx, lcy; // last control point (C/S or Q/T)
  var lastCmd = '';

  double num() => tokens[i++] as double;
  bool hasNum() => i < tokens.length && tokens[i] is double;

  while (i < tokens.length) {
    if (tokens[i] is String) {
      cmd = tokens[i++] as String;
    } else if (cmd == 'M') {
      cmd = 'L';
    } else if (cmd == 'm') {
      cmd = 'l';
    }
    final rel = cmd == cmd.toLowerCase();
    final ox = rel ? cx : 0.0, oy = rel ? cy : 0.0;
    switch (cmd.toUpperCase()) {
      case 'M':
        cx = ox + num();
        cy = oy + num();
        sx = cx;
        sy = cy;
        path.moveTo(cx, cy);
        lcx = lcy = null;
      case 'L':
        cx = ox + num();
        cy = oy + num();
        path.lineTo(cx, cy);
        lcx = lcy = null;
      case 'H':
        cx = (rel ? cx : 0) + num();
        path.lineTo(cx, cy);
        lcx = lcy = null;
      case 'V':
        cy = (rel ? cy : 0) + num();
        path.lineTo(cx, cy);
        lcx = lcy = null;
      case 'C':
        final x1 = ox + num(), y1 = oy + num();
        final x2 = ox + num(), y2 = oy + num();
        cx = ox + num();
        cy = oy + num();
        path.cubicTo(x1, y1, x2, y2, cx, cy);
        lcx = x2;
        lcy = y2;
      case 'S':
        final reflect = 'CcSs'.contains(lastCmd) && lcx != null;
        final x1 = reflect ? 2 * cx - lcx : cx;
        final y1 = reflect ? 2 * cy - lcy! : cy;
        final x2 = ox + num(), y2 = oy + num();
        cx = ox + num();
        cy = oy + num();
        path.cubicTo(x1, y1, x2, y2, cx, cy);
        lcx = x2;
        lcy = y2;
      case 'Q':
        final x1 = ox + num(), y1 = oy + num();
        cx = ox + num();
        cy = oy + num();
        path.quadraticBezierTo(x1, y1, cx, cy);
        lcx = x1;
        lcy = y1;
      case 'T':
        final reflect = 'QqTt'.contains(lastCmd) && lcx != null;
        final x1 = reflect ? 2 * cx - lcx : cx;
        final y1 = reflect ? 2 * cy - lcy! : cy;
        cx = ox + num();
        cy = oy + num();
        path.quadraticBezierTo(x1, y1, cx, cy);
        lcx = x1;
        lcy = y1;
      case 'A':
        final rx = num(), ry = num(), rot = num();
        final large = num() != 0, sweep = num() != 0;
        final x = ox + num(), y = oy + num();
        if (rx == 0 || ry == 0) {
          path.lineTo(x, y);
        } else {
          path.arcToPoint(
            Offset(x, y),
            radius: Radius.elliptical(rx.abs(), ry.abs()),
            rotation: rot,
            largeArc: large,
            clockwise: sweep,
          );
        }
        cx = x;
        cy = y;
        lcx = lcy = null;
      case 'Z':
        path.close();
        cx = sx;
        cy = sy;
        lcx = lcy = null;
        // A number after Z continues with an implicit lineto.
        if (hasNum()) cmd = rel ? 'l' : 'L';
      default:
        throw FormatException('Unsupported path command "$cmd"', data);
    }
    lastCmd = cmd;
  }
  return path;
}

List<Object> _tokenize(String data) {
  final out = <Object>[];
  final re = RegExp(r'[MmLlHhVvCcSsQqTtAaZz]|[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?');
  for (final m in re.allMatches(data)) {
    final t = m.group(0)!;
    final c = t.codeUnitAt(0);
    final isLetter = (c >= 65 && c <= 90) || (c >= 97 && c <= 122);
    if (isLetter && t != 'e' && t != 'E') {
      out.add(t);
    } else {
      out.add(double.parse(t));
    }
  }
  return out;
}
