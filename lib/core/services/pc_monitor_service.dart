import 'dart:convert';

import 'package:docket/models/resources_model/resources_model.dart';
import 'package:flutter/services.dart';

/// The PC's usage once a second, or every five seconds on battery. Read in
/// windows/runner/readers, and only while somebody listens.
class PcMonitorService {
  static const EventChannel _channel = EventChannel('docket/resources');

  Stream<ResourcesModel> watch() => _channel.receiveBroadcastStream().map(
    // The channel's nested maps are untyped, which JSON puts right.
    (reading) => ResourcesModel.fromJson(
      jsonDecode(jsonEncode(reading)) as Map<String, dynamic>,
    ),
  );
}
