import 'dart:io';

import 'package:flutter/foundation.dart';

/// Docket is one app with two jobs. The platform decides which one it does.
enum DeviceRole {
  phone,
  desktop;

  static DeviceRole detect() {
    // Lets a debug build act as the phone on the PC:
    // flutter run -d windows --dart-define=DOCKET_ROLE=phone
    const forced = String.fromEnvironment('DOCKET_ROLE');
    if (kDebugMode && forced.isNotEmpty) {
      return DeviceRole.values.byName(forced);
    }
    return Platform.isAndroid || Platform.isIOS
        ? DeviceRole.phone
        : DeviceRole.desktop;
  }
}
