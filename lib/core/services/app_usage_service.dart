import 'dart:convert';

import 'package:docket/models/app_model/app_model.dart';
import 'package:flutter/services.dart';

/// The apps that use the PC the most, and the icons of apps. Read in
/// windows/runner/readers, the apps only while somebody listens.
class AppUsageService {
  static const EventChannel _apps = EventChannel('docket/apps');
  static const MethodChannel _icons = MethodChannel('docket/app_icon');

  Stream<List<AppUsageModel>> watch() => _apps.receiveBroadcastStream().map(
    (reading) => [
      // The channel's maps are untyped, which JSON puts right.
      for (final app in jsonDecode(jsonEncode(reading)) as List<dynamic>)
        AppUsageModel.fromJson(app as Map<String, dynamic>),
    ],
  );

  /// A PNG, or null when Windows has no icon for the app.
  Future<Uint8List?> icon(int app) =>
      _icons.invokeMethod<Uint8List>('read', app);
}
