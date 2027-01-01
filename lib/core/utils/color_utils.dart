import 'package:flutter/painting.dart';

/// Colors travel as 0xRRGGBB.
HSVColor hsvOf(int rgb) => HSVColor.fromColor(Color(0xFF000000 | rgb));

int rgbOf(HSVColor color) => color.toColor().toARGB32() & 0xFFFFFF;

/// "#B4308F".
String hexOf(int rgb) =>
    '#${rgb.toRadixString(16).padLeft(6, '0').toUpperCase()}';

/// Null until all six digits are there.
int? parseHex(String text) {
  final digits = text.trim().replaceFirst('#', '');
  return RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(digits)
      ? int.parse(digits, radix: 16)
      : null;
}
