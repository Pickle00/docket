import 'package:flutter/material.dart';

/// Colors from the Figma file. Docket is black by design, like a bedside
/// clock, so there is no light version.
abstract final class AppColors {
  static const Color screen = Color(0xFF000000);
  static const Color panel = Color(0xFF18181B);
  static const Color track = Color(0xFF323238);
  static const Color text = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA6A6AE);

  static const Color ok = Color(0xFF3DDC84);
  static const Color waiting = Color(0xFFFF8A3D);
  static const Color alert = Color(0xFFFF453A);
  // The gradient of the Docket mark, from its top left to its bottom right.
  static const List<Color> mark = [
    Color(0xFFFF8A3D),
    Color(0xFFFF4F8B),
    Color(0xFF8B6BFF),
    Color(0xFF36C8F4),
  ];
  // Deep enough to read as colours, and at least 3:1 against both the panel
  // and the empty part of a ring.
  static const Color cpu = Color(0xFF1E88FF);
  static const Color gpu = Color(0xFFFF6A00);
  static const Color memory = Color(0xFF00C853);
  static const Color disk = Color(0xFFA45CFF);
  static const Color network = Color(0xFF36C8F4);
  static const Color minutes = Color(0xFFFF8A3D);

  static const Color nightPanel = Color(0xFF160403);
  static const Color nightTrack = Color(0xFF3A0D0A);
  static const Color nightText = Color(0xFFFF3B30);
  static const Color nightSecondary = Color(0xFFB32D25);
}
