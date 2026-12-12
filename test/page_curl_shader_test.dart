import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('curl shader samples its images upright on every backend', () {
    // The samplers hold layer snapshots, which are upright on OpenGL ES too.
    // A y flip for OpenGL ES (needed only for ImageFilter.shader's backdrop)
    // drew the turning leaf upside down on phones that run Impeller on GLES.
    final source = File('shaders/page_curl.frag').readAsStringSync();
    expect(source, isNot(contains('#ifdef IMPELLER_TARGET_OPENGLES')));
    expect(source, isNot(contains('1.0 - uv.y')));
    expect(source, isNot(contains('1.0 - uvf.y')));
  });
}
