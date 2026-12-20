import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quran_offline/app/app_theme.dart';

/// A prophet's name as written inside [ProphetNameMedallion].
class ProphetMedallionName {
  const ProphetMedallionName(this.arabic, this.latin, {String? latinId})
      : latinId = latinId ?? latin;

  final String arabic;
  final String latin;

  /// Indonesian spelling, when it differs from [latin].
  final String latinId;

  String latinFor(String language) => language == 'id' ? latinId : latin;

  static const _names = <String, ProphetMedallionName>{
    'adam': ProphetMedallionName('آدَم', 'Adam'),
    'nuh': ProphetMedallionName('نُوح', 'Nuh'),
    'hud': ProphetMedallionName('هُود', 'Hud'),
    'ibrahim': ProphetMedallionName('إِبْرَاهِيم', 'Ibrahim'),
    'lut': ProphetMedallionName('لُوط', 'Lut'),
    'yusuf': ProphetMedallionName('يُوسُف', 'Yusuf'),
    'ayyub': ProphetMedallionName('أَيُّوب', 'Ayyub'),
    'syuaib':
        ProphetMedallionName('شُعَيْب', 'Shu\'ayb', latinId: 'Syu\'aib'),
    'musa': ProphetMedallionName('مُوسَى', 'Musa'),
    'sulaiman': ProphetMedallionName('سُلَيْمَان', 'Sulaiman'),
    'yunus': ProphetMedallionName('يُونُس', 'Yunus'),
    'zakaria':
        ProphetMedallionName('زَكَرِيَّا', 'Zakariyya', latinId: 'Zakaria'),
    'isa': ProphetMedallionName('عِيسَى', 'Isa'),
    'muhammad': ProphetMedallionName('مُحَمَّد', 'Muhammad'),
  };

  /// Null for a key this build does not know (a newer catalog).
  static ProphetMedallionName? of(String prophetKey) => _names[prophetKey];
}

/// Twelve-point frame with a prophet's name in Arabic and Latin. The frame is
/// the same for every prophet; colors come from the theme.
///
/// Decorative: the row next to it already reads the name, so it is hidden from
/// screen readers and ignores the text scale to stay inside the frame.
class ProphetNameMedallion extends StatelessWidget {
  const ProphetNameMedallion({
    super.key,
    required this.name,
    required this.language,
    this.size = 72,
  });

  final ProphetMedallionName name;
  final String language;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ink = colorScheme.onTint;

    return ExcludeSemantics(
      child: MediaQuery.withNoTextScaling(
        child: CustomPaint(
          painter: _MedallionFramePainter(fill: colorScheme.tint, line: ink),
          child: SizedBox.square(
            dimension: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: size * 0.16,
                  width: size * 0.58,
                  height: size * 0.44,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      name.arabic,
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'ScheherazadeNew',
                        fontSize: size * 0.26,
                        height: 1.5,
                        color: ink,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: size * 0.625,
                  width: size * 0.52,
                  height: size * 0.16,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      name.latinFor(language).toUpperCase(),
                      textDirection: TextDirection.ltr,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontSize: size * 0.115,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                        color: ink,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MedallionFramePainter extends CustomPainter {
  const _MedallionFramePainter({required this.fill, required this.line});

  final Color fill;
  final Color line;

  static const _points = 12;

  /// Star with [_points] tips joined by inward curves.
  static Path _star(Offset center, double tip, double valley) {
    const step = 2 * math.pi / _points;
    Offset at(double angle, double radius) =>
        center + Offset(math.cos(angle), math.sin(angle)) * radius;

    final start = at(-math.pi / 2, tip);
    final path = Path()..moveTo(start.dx, start.dy);
    for (var i = 0; i < _points; i++) {
      final angle = -math.pi / 2 + i * step;
      final control = at(angle + step / 2, valley);
      final end = at(angle + step, tip);
      path.quadraticBezierTo(control.dx, control.dy, end.dx, end.dy);
    }
    return path..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final side = size.shortestSide;
    final center = size.center(Offset.zero);

    // The round-joined stroke softens the outer tips.
    final outer = _star(center, side * 0.46, side * 0.38);
    canvas.drawPath(
      outer,
      Paint()
        ..color = fill
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      outer,
      Paint()
        ..color = fill
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = side * 0.08,
    );
    canvas.drawPath(
      _star(center, side * 0.435, side * 0.36),
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.miter
        ..strokeWidth = side * 0.018,
    );
  }

  @override
  bool shouldRepaint(_MedallionFramePainter oldDelegate) =>
      oldDelegate.fill != fill || oldDelegate.line != line;
}
