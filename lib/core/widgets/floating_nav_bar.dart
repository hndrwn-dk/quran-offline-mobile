import 'package:quran_offline/core/widgets/app_icons.dart';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quran_offline/app/app_theme.dart';
import 'package:quran_offline/core/utils/system_bottom_inset.dart';
import 'package:quran_offline/features/audio/global_recitation_bar.dart';

/// Space tab content needs so it clears the floating pill.
///
/// Uses [MediaQueryData.viewPadding], so a [Scaffold] that already reports the
/// bar through [MediaQueryData.padding] does not add the height twice.
/// [systemBottomInset] overrides the system nav/gesture bar height when the
/// caller knows it better than [mediaQuery] (see [FloatingNavBarInset]).
double floatingNavBarBottomPadding(
  MediaQueryData mediaQuery, {
  double? systemBottomInset,
}) {
  if (imeVisible(mediaQuery)) return 0;
  return FloatingNavBar.barHeight +
      FloatingNavBar.bottomMargin +
      (systemBottomInset ?? mediaQuery.viewPadding.bottom);
}

/// Height of the system nav/gesture bar under the floating pill.
///
/// The home [Scaffold] has a `bottomNavigationBar`, so it strips the bottom
/// [MediaQueryData.viewPadding] from its body. Tab content would then see 0
/// and stop short by that height, so the window's own inset is read too.
double _windowBottomInset(BuildContext context, MediaQueryData mediaQuery) {
  final view = View.maybeOf(context);
  final fromView =
      view == null ? 0.0 : view.viewPadding.bottom / view.devicePixelRatio;
  return math.max(mediaQuery.viewPadding.bottom, fromView);
}

/// Tells tab content whether the home shell shows its [FloatingNavBar].
///
/// The home [Scaffold] resizes for the keyboard and strips
/// [MediaQueryData.viewInsets] from its body, so tabs cannot see the keyboard
/// themselves.
class FloatingNavBarVisibility extends InheritedWidget {
  const FloatingNavBarVisibility({
    super.key,
    required this.visible,
    required super.child,
  });

  final bool visible;

  /// Defaults to true outside the home shell.
  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<FloatingNavBarVisibility>()
          ?.visible ??
      true;

  @override
  bool updateShouldNotify(FloatingNavBarVisibility oldWidget) =>
      visible != oldWidget.visible;
}

/// Insets [child] by [floatingNavBarBottomPadding], plus the mini player's
/// height while [GlobalRecitationBar] shows above the nav bar. No inset while
/// the nav bar is hidden (see [FloatingNavBarVisibility]).
class FloatingNavBarInset extends ConsumerWidget {
  const FloatingNavBarInset({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaQuery = MediaQuery.of(context);
    final navBar = FloatingNavBarVisibility.of(context)
        ? floatingNavBarBottomPadding(
            mediaQuery,
            systemBottomInset: _windowBottomInset(context, mediaQuery),
          )
        : 0.0;
    final miniPlayer = ref.watch(showGlobalRecitationBarProvider)
        ? GlobalRecitationBar.extentAboveNavBar
        : 0.0;
    final bottom = navBar > 0 ? navBar + miniPlayer : 0.0;
    // Keep the Padding at 0 too: dropping it would remount [child] and close
    // the keyboard that was just opened.
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: child,
    );
  }
}

class FloatingNavDestination {
  const FloatingNavDestination({
    this.key,
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final Key? key;
  final AppIconData icon;
  final AppIconData selectedIcon;
  final String label;
}

/// Pill navigation bar. Colors come from [ColorScheme].
class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
  });

  static const double barHeight = 64;
  static const double bottomMargin = 12;
  static const double horizontalMargin = 16;
  static const double itemExtent = 48;

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<FloatingNavDestination> destinations;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = colorScheme.brightness == Brightness.dark;
    final solid = MediaQuery.highContrastOf(context);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          horizontalMargin,
          0,
          horizontalMargin,
          bottomMargin,
        ),
        child: DecoratedBox(
          key: const Key('floating_nav_capsule'),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color:
                    colorScheme.shadow.withValues(alpha: isDark ? 0.45 : 0.14),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            // Grouped with the mini player blur (BackdropGroup in app.dart).
            child: BackdropFilter.grouped(
              // Solid when the user asked for more contrast.
              enabled: !solid,
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Material(
                color: colorScheme.card.withValues(alpha: solid ? 1 : 0.78),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32),
                  side: BorderSide(
                    color: isDark
                        ? colorScheme.outlineVariant
                        : Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: SizedBox(
                  height: barHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final selectedMax = math.max(
                          itemExtent,
                          constraints.maxWidth -
                              itemExtent * (destinations.length - 1),
                        );
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            for (var index = 0;
                                index < destinations.length;
                                index++)
                              _FloatingNavButton(
                                destination: destinations[index],
                                selected: index == selectedIndex,
                                maxWidth: index == selectedIndex
                                    ? selectedMax
                                    : itemExtent,
                                onTap: () {
                                  if (index != selectedIndex) {
                                    HapticFeedback.selectionClick();
                                  }
                                  onDestinationSelected(index);
                                },
                              ),
                          ],
                        );
                      },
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

class _FloatingNavButton extends StatelessWidget {
  const _FloatingNavButton({
    required this.destination,
    required this.selected,
    required this.maxWidth,
    required this.onTap,
  });

  final FloatingNavDestination destination;
  final bool selected;
  final double maxWidth;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final foreground = selected
        ? colorScheme.onPrimaryContainer
        : colorScheme.onSurfaceVariant;

    return Semantics(
      key: destination.key,
      label: destination.label,
      selected: selected,
      button: true,
      child: Tooltip(
        message: destination.label,
        excludeFromSemantics: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: ExcludeSemantics(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
                minHeight: FloatingNavBar.itemExtent,
                maxHeight: FloatingNavBar.itemExtent,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  height: FloatingNavBar.itemExtent,
                  constraints: const BoxConstraints(
                    minWidth: FloatingNavBar.itemExtent,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: selected ? 14 : 0,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected
                        ? colorScheme.primaryContainer
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppIcon(
                        selected ? destination.selectedIcon : destination.icon,
                        size: selected ? 20 : 22,
                        color: foreground,
                      ),
                      if (selected) ...[
                        const SizedBox(width: 6),
                        Text(
                          destination.label,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: foreground,
                            height: 1.1,
                          ),
                        ),
                      ],
                    ],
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
