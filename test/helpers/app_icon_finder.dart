import 'package:flutter_test/flutter_test.dart';
import 'package:quran_offline/core/widgets/app_icons.dart';

/// Finds [AppIcon] widgets that draw [icon] (the app's replacement for
/// `find.byIcon`).
Finder findAppIcon(AppIconData icon) => find.byWidgetPredicate(
      (widget) => widget is AppIcon && widget.icon == icon,
      description: 'AppIcon(${icon.pathData.substring(0, 12)}…)',
    );
