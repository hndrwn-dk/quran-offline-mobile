import 'package:flutter/material.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';

/// One of the five verse actions on a reader card (play, highlight, note,
/// share, bookmark).
///
/// Same touch target and ink as the [IconButton] it wraps, with a few details
/// so it feels direct:
/// - the icon dips the moment a finger lands (pointer-down), not on release;
/// - swapping icons (play/pause, bookmark/filled) cross-fades instead of
///   jumping;
/// - colour changes (highlight colour, note/bookmark set) blend.
/// All of it is instant when the system asks to reduce motion.
class ReaderActionButton extends StatefulWidget {
  const ReaderActionButton({
    super.key,
    required this.icon,
    required this.color,
    required this.onPressed,
    this.tooltip,
  });

  final AppIconData icon;
  final Color color;
  final VoidCallback onPressed;
  final String? tooltip;

  /// Drawn on the 24dp grid's scale (a 20dp icon thins the 1.8 stroke to 1.5dp).
  static const double iconSize = 22;

  static const BoxConstraints constraints =
      BoxConstraints(minWidth: 40, minHeight: 44);

  static const double pressedScale = 0.86;

  @override
  State<ReaderActionButton> createState() => _ReaderActionButtonState();
}

class _ReaderActionButtonState extends State<ReaderActionButton> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    Duration d(int ms) => reduceMotion ? Duration.zero : Duration(milliseconds: ms);

    final icon = TweenAnimationBuilder<Color?>(
      tween: ColorTween(end: widget.color),
      duration: d(200),
      curve: Curves.easeOut,
      builder: (context, color, _) => AnimatedSwitcher(
        duration: d(180),
        switchInCurve: Curves.easeOut,
        switchOutCurve: Curves.easeIn,
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.8, end: 1).animate(animation),
            child: child,
          ),
        ),
        child: AppIcon(
          widget.icon,
          key: ValueKey(widget.icon.pathData + widget.icon.filled.toString()),
          size: ReaderActionButton.iconSize,
          color: color,
        ),
      ),
    );

    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: IconButton(
        tooltip: widget.tooltip,
        icon: AnimatedScale(
          scale: _pressed ? ReaderActionButton.pressedScale : 1,
          // Quick dip on press, a slightly softer return on release.
          duration: d(_pressed ? 90 : 160),
          curve: Curves.easeOut,
          child: icon,
        ),
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: ReaderActionButton.constraints,
        // The button is a little taller than wide; keep the ink a circle.
        style: IconButton.styleFrom(shape: const CircleBorder()),
        onPressed: widget.onPressed,
      ),
    );
  }
}
