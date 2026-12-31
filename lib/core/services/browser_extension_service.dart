import 'dart:io';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:flutter/services.dart';

/// The things Windows does for the set-up of the browser extension.
class BrowserExtensionService {
  /// The extension is installed beside the app.
  Directory get folder => Directory(
    '${File(Platform.resolvedExecutable).parent.path}'
    '${Platform.pathSeparator}browser_extension',
  );

  Future<void> showFolder() async {
    if (!folder.existsSync()) {
      throw const ExtensionSetupException('The extension folder is missing');
    }
    try {
      await Process.start('explorer.exe', [folder.path]);
    } on ProcessException catch (e) {
      throw ExtensionSetupException(e.message);
    }
  }

  Future<void> copy(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on PlatformException catch (e) {
      throw ExtensionSetupException(e.code);
    }
  }
}
