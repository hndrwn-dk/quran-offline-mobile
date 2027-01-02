import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Ramadan Tracker finds the provider by this name; the caller check is in
/// ReadingPositionProvider.query, so no other access may be granted here.
void main() {
  test('the reading position provider is declared and grants nothing else', () {
    final manifest =
        File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
    final provider = RegExp(r'<provider\b[^>]*ReadingPositionProvider[^>]*>')
        .firstMatch(manifest)
        ?.group(0);

    expect(provider, isNotNull);
    expect(provider, contains('android:name=".reading.ReadingPositionProvider"'));
    expect(
      provider,
      contains(r'android:authorities="${applicationId}.readingposition"'),
    );
    expect(provider, contains('android:exported="true"'));
    expect(provider, isNot(contains('grantUriPermissions')));
  });
}
