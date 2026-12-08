import 'package:quran_offline/core/widgets/app_icons.dart';
import 'package:quran_offline/core/utils/app_localizations.dart';

/// Line icons (the app icon set) for Jelajahi hub sections and category grids.
class ExploreIcons {
  ExploreIcons._();

  static const hubSectionAssets = <String, String>{
    'prophet': 'assets/icon/explore/explore_hub_prophet.png',
    'science': 'assets/icon/explore/explore_hub_science.png',
    'asma': 'assets/icon/explore/explore_hub_asma.png',
    'life_theme': 'assets/icon/explore/explore_hub_life_theme.png',
  };

  /// Bundled PNG for hub rows; null falls back to [hubSection] Material icon.
  /// Hub rows use the line icon set; the PNG illustrations are no longer shown.
  static String? hubSectionAsset(String section) => null;

  /// Short text shown in the hub badge instead of an icon (Asmaul Husna
  /// shows its count, as in the design).
  static String? hubSectionBadge(String section) =>
      section == 'asma' ? '99' : null;

  static AppIconData hubSection(String section) {
    return switch (section) {
      'prophet' => AppIcons.prayer,
      'science' => AppIcons.sparkle,
      'asma' => AppIcons.sparkle,
      'life_theme' => AppIcons.leaf,
      'favorite' => AppIcons.heart,
      _ => AppIcons.grid,
    };
  }

  static AppIconData scienceCategory(String key) {
    return switch (key) {
      'cosmos' => AppIcons.language,
      'biology' => AppIcons.leaf,
      'earth' => AppIcons.mountain,
      'physics' => AppIcons.sparkle,
      _ => AppIcons.lightbulb,
    };
  }

  static const themeCategoryAssets = <String, String>{
    'forgiveness': 'assets/icon/explore/explore_daily_forgiveness.png',
    'faith': 'assets/icon/explore/explore_daily_faith.png',
    'patience': 'assets/icon/explore/explore_theme_patience.png',
    'trials': 'assets/icon/explore/explore_daily_trials.png',
    'protection': 'assets/icon/explore/explore_daily_protection.png',
    'provision': 'assets/icon/explore/explore_daily_provision.png',
    'family': 'assets/icon/explore/explore_daily_family.png',
    'gratitude': 'assets/icon/explore/explore_daily_gratitude.png',
    'hope': 'assets/icon/explore/explore_theme_hope.png',
    'character': 'assets/icon/explore/explore_theme_character.png',
    'world_hereafter': 'assets/icon/explore/explore_daily_world_hereafter.png',
  };

  /// Topic rows use the line icon set; the PNG illustrations are no longer shown.
  static String? themeCategoryAsset(String key) => null;

  static AppIconData themeCategory(String key) {
    final normalized =
        AppLocalizations.normalizeLifeSituationCategoryKey(key);
    return switch (normalized) {
      'forgiveness' => AppIcons.heartPlus,
      'faith' => AppIcons.heart,
      'patience' => AppIcons.hourglass,
      'trials' => AppIcons.mountain,
      'protection' => AppIcons.shield,
      'provision' => AppIcons.explore,
      'family' => AppIcons.people,
      'gratitude' => AppIcons.heart,
      'hope' => AppIcons.sun,
      'character' => AppIcons.person,
      'worship' => AppIcons.prayer,
      'wealth' => AppIcons.leaf,
      'world_hereafter' => AppIcons.sparkle,
      _ => AppIcons.bookmark,
    };
  }

  static const prophetAssets = <String, String>{
    'muhammad': 'assets/icon/explore/explore_prophet_muhammad.png',
  };

  /// Prophet rows use the line icon set; the PNG illustration is no longer shown.
  static String? prophetAsset(String key) => null;

  static AppIconData prophet(String key) {
    return switch (key) {
      'ibrahim' || 'ismail' || 'ishaq' || 'yaqub' => AppIcons.heart,
      'musa' || 'harun' => AppIcons.waves,
      'isa' => AppIcons.heartPlus,
      'muhammad' => AppIcons.mosque,
      _ => AppIcons.person,
    };
  }
}
