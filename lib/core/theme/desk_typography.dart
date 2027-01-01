import 'package:docket/core/theme/app_typography.dart';
import 'package:flutter/painting.dart';

/// Text sizes of the desk display, for a screen of [DeskSizes.height] units.
abstract final class DeskTypography {
  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static const TextStyle clock = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 300,
    height: 264 / 300,
    letterSpacing: -12,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle hero = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 100,
    height: 1,
    letterSpacing: -3,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle appPercent = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 96,
    height: 1.15,
    letterSpacing: -2.88,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );
  static const TextStyle pageTitle = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 34,
    height: 42 / 34,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle appName = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle toast = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 48,
    height: 1.25,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle lyricLarge = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 56,
    height: 62 / 56,
    letterSpacing: -0.84,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle tileName = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle tileUnit = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle appShare = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 26,
    height: 32 / 26,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );
  static const TextStyle tileValue = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 54,
    height: 62 / 54,
    letterSpacing: -1.08,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );
  static const TextStyle value = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 46,
    height: 48 / 46,
    letterSpacing: -0.92,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle heading = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 40,
    height: 46 / 40,
    letterSpacing: -0.4,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle lyric = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 34,
    height: 40 / 34,
    letterSpacing: -0.34,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle gauge = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 29,
    height: 32 / 29,
    letterSpacing: -0.58,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle large = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 26,
    height: 32 / 26,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle stat = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w600,
    fontFeatures: _tabular,
  );
  static const TextStyle sceneLarge = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle title = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle body = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 19,
    height: 24 / 19,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle label = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w500,
  );
  static const TextStyle caption = TextStyle(
    fontFamily: AppTypography.family,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w500,
    fontFeatures: _tabular,
  );
}
