import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Bundled OFL fonts whose licence must ship with the app. Each `OFL.txt`
/// is declared as an asset in pubspec.yaml.
const fontLicenseAssets = <String, String>{
  'Digital Khatt V2': 'assets/fonts/digital_khatt/OFL.txt',
  'Scheherazade New': 'assets/fonts/scheherazade_new/OFL.txt',
  'Roboto': 'assets/fonts/roboto/OFL.txt',
  'Noto Nastaliq Urdu': 'assets/fonts/noto_nastaliq_urdu/OFL.txt',
};

/// Adds the bundled font licences to the app's licence page.
void registerFontLicenses() {
  LicenseRegistry.addLicense(() async* {
    for (final entry in fontLicenseAssets.entries) {
      final text = await rootBundle.loadString(entry.value);
      yield LicenseEntryWithLineBreaks([entry.key], text);
    }
  });
}
