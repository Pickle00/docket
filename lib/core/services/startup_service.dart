import 'dart:io';

import 'package:docket/core/di/app_flavor.dart';
import 'package:docket/core/errors/app_exceptions.dart';
import 'package:win32_registry/win32_registry.dart';

/// Adds Docket to the apps that Windows opens when the user signs in.
class StartupService {
  static const String _runPath =
      r'Software\Microsoft\Windows\CurrentVersion\Run';

  /// Where Windows keeps the on and off choices from its own Startup apps list.
  static const String _choicePath =
      r'Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run';
  static const String _entry = appName;

  /// The argument tells the app to open quietly. Must match main.cpp.
  String get _command => '"${Platform.resolvedExecutable}" --startup';

  bool isEnabled() => _guard(() {
    if (CURRENT_USER.getString(_entry, path: _runPath) != _command) {
      return false;
    }
    // An odd first byte means the user turned it off in Windows.
    final choice = CURRENT_USER.getBinary(_entry, path: _choicePath);
    return choice == null || choice.isEmpty || choice.first.isEven;
  });

  void setEnabled({required bool enabled}) => _guard(() {
    if (enabled) {
      final run = CURRENT_USER.create(_runPath);
      try {
        run.setValue(_entry, RegistryValue.string(_command));
      } finally {
        run.close();
      }
      _remove(_choicePath);
    } else {
      _remove(_runPath);
    }
  });

  void _remove(String path) {
    if (CURRENT_USER.getValue(_entry, path: path) == null) return;
    final key = CURRENT_USER.create(path);
    try {
      key.removeValue(_entry);
    } finally {
      key.close();
    }
  }

  T _guard<T>(T Function() action) {
    try {
      return action();
    } on Exception catch (e) {
      throw StartupException(e.toString());
    }
  }
}
