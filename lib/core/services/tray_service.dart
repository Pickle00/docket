import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Docket's icon next to the clock. While it is there, closing the window only
/// hides it. The icon and its menu live in windows/runner/tray_icon.cpp.
class TrayService {
  TrayService() {
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'disconnect':
          _disconnects.add(null);
        case 'visibility':
          _windowVisible.value = call.arguments as bool;
      }
    });
    unawaited(_readVisibility());
  }

  static const MethodChannel _channel = MethodChannel('docket/tray');
  final StreamController<void> _disconnects = StreamController.broadcast();
  final ValueNotifier<bool> _windowVisible = ValueNotifier(true);

  /// The user picked Disconnect in the menu.
  Stream<void> get disconnects => _disconnects.stream;

  /// False while the window is closed to the tray or minimized.
  ValueListenable<bool> get windowVisible => _windowVisible;

  Future<void> _readVisibility() async {
    _windowVisible.value =
        await _channel.invokeMethod<bool>('isVisible') ?? true;
  }

  Future<void> update({required String status, required bool canDisconnect}) =>
      _channel.invokeMethod('update', {
        'status': status,
        'canDisconnect': canDisconnect,
      });
}
