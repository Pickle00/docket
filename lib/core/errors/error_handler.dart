import 'package:docket/core/errors/app_exceptions.dart';
import 'package:flutter/foundation.dart';

/// Turns exceptions into text for people. Details go to the debug log only.
abstract final class ErrorHandler {
  static String formatError(Object error, {required String customMessage}) {
    if (kDebugMode) debugPrint('Docket error: ${error.runtimeType}');
    return switch (error) {
      IdentityChangedException() =>
        "This phone's security key has changed. Pair it again.",
      _ => customMessage,
    };
  }
}
