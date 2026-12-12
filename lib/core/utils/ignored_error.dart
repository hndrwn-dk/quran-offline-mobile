import 'package:flutter/foundation.dart';

/// Records an error the app recovers from without telling the user.
///
/// Debug builds print where it happened and the error; release builds print
/// nothing, so no file path or user content reaches the device log.
void logIgnoredError(String where, Object error) {
  if (kDebugMode) debugPrint('$where: $error');
}
