import 'package:docket/core/utils/cover_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart';

/// The main color of a PNG icon, or null when it is not a picture. Runs on
/// another thread, because decoding takes a while.
Future<int?> iconColor(Uint8List png) => compute(_color, png);

int? _color(Uint8List png) {
  final Image? decoded;
  try {
    decoded = decodePng(png);
  } catch (_) {
    return null;
  }
  return decoded == null ? null : mainColor(decoded);
}
