import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

/// Suggests a name for this device. Phones use the model, because the name set
/// by the owner often contains their own name.
class DeviceNameService {
  DeviceNameService({DeviceInfoPlugin? plugin})
    : _plugin = plugin ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _plugin;

  Future<String> suggestedName() async {
    if (Platform.isAndroid) return (await _plugin.androidInfo).model;
    if (Platform.isIOS) return (await _plugin.iosInfo).modelName;
    return Platform.localHostname;
  }
}
