import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:quran_offline/app/app_theme.dart';

/// Twelve-point frame with a prophet's name in Arabic, the same in every app
/// language. The frame never changes; colors come from the theme.
///
/// Decorative: the row next to it already reads the name, so it is hidden from
/// screen readers and ignores the text scale to stay inside the frame.
class ProphetNameMedallion extends StatelessWidget {
  const ProphetNameMedallion({
    super.key,
    required this.arabicName,
    this.size = 40,
  });

  final String arabicName;

  /// Defaults to the icon box size of the other Jelajahi rows.
  final double size;

  /// Without vowel marks: they blur and touch the frame at this size.
  static const _arabicNames = <String, String>{
    'adam': 'آدم',
    'nuh': 'نوح',
    'hud': 'هود',
    'ibrahim': 'إبراهيم',
    'lut': 'لوط',
    'yusuf': 'يوسف',
    'ayyub': 'أيوب',
    'syuaib': 'شعيب',
    'musa': 'موسى',
    'sulaiman': 'سليمان',
    'yunus': 'يونس',
    'zakaria': 'زكريا',
    'isa': 'عيسى',
    'muhammad': 'محمد',
  };

  /// Null for a key this build does not know (a newer catalog).
  static String? arabicNameOf(String prophetKey) => _arabicNames[prophetKey];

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
            // Slightly above center: most names have tails below the baseline.
            child: Align(
              alignment: const Alignment(0, -0.06),
              child: SizedBox(
                width: size * 0.6,
                height: size * 0.66,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    arabicName,
                    textDirection: TextDirection.rtl,
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily: 'ScheherazadeNew',
                      fontSize: size * 0.34,
                      height: 1.5,
                      color: ink,
                    ),
                  ),
                ),
              ),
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
