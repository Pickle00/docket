import 'package:docket/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Text sizes from the Figma file.
abstract final class AppTypography {
  static const String family = 'Google Sans Flex';

  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 72,
      height: 1.1,
      fontWeight: FontWeight.w600,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    displayMedium: TextStyle(
      fontSize: 56,
      height: 1.1,
      fontWeight: FontWeight.w600,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    headlineMedium: TextStyle(
      fontSize: 32,
      height: 1.25,
      fontWeight: FontWeight.w600,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      height: 1.33,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontSize: 18,
      height: 1.4,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: TextStyle(
      fontSize: 15,
      height: 1.47,
      fontWeight: FontWeight.w500,
    ),
    bodySmall: TextStyle(
      fontSize: 13,
      height: 1.38,
      fontWeight: FontWeight.w500,
      color: AppColors.textSecondary,
    ),
    labelLarge: TextStyle(
      fontSize: 15,
      height: 1.47,
      fontWeight: FontWeight.w500,
    ),
  );
}
