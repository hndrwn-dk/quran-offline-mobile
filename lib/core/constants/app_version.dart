/// Application version info. Keep in sync with pubspec.yaml version.
class AppVersion {
  static const String version = '1.4.2';
  static const int buildNumber = 85;

  /// Full display string, e.g. "1.0.1 (18)"
  static String get display => '$version ($buildNumber)';
}
