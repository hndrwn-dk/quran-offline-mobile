import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('curl shader samples its images upright on every backend', () {
    // The samplers hold layer snapshots, which sample upright on OpenGL ES
    // too since Flutter 3.47 (engine #186556). A y flip for OpenGL ES drew
    // the turning leaf upside down on phones that run Impeller on GLES.
    final source = File('shaders/page_curl.frag').readAsStringSync();
    final code = source
        .split('\n')
        .where((line) => !line.trimLeft().startsWith('//'))
        .join('\n');
    expect(code, isNot(contains('IMPELLER_TARGET_OPENGLES')));
    // Any "1 - x.y" style flip of a texture coordinate.
    expect(code, isNot(matches(RegExp(r'1(\.0*)?\s*-\s*\w+\.y\b'))));
  });
}
