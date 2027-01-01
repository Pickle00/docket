import 'dart:convert';

import 'package:docket/models/volume_model/volume_model.dart';
import 'package:flutter/services.dart';

/// The volume mixer of Windows. Read in
/// windows/runner/readers/volume_reader.cpp, and only while somebody listens.
class VolumeService {
  static const EventChannel _volume = EventChannel('docket/volume');
  static const MethodChannel _control = MethodChannel('docket/volume_control');

  /// Null when the PC has no sound output.
  Stream<VolumeModel?> watch() => _volume.receiveBroadcastStream().map(
    (reading) => reading == null
        ? null
        // The channel's nested maps are untyped, which JSON puts right.
        : VolumeModel.fromJson(
            jsonDecode(jsonEncode(reading)) as Map<String, dynamic>,
          ),
  );

  /// Also unmutes the channel.
  Future<void> setLevel(int channel, int level) =>
      _control.invokeMethod('setLevel', {'channel': channel, 'level': level});

  Future<void> setMuted(int channel, {required bool muted}) =>
      _control.invokeMethod('setMuted', {'channel': channel, 'muted': muted});
}
