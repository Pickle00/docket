import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/app_typography.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  static ThemeData get dark {
    const scheme = ColorScheme.dark(
      primary: AppColors.text,
      onPrimary: AppColors.screen,
      secondaryContainer: AppColors.track,
      onSecondaryContainer: AppColors.text,
      surface: AppColors.screen,
      onSurface: AppColors.text,
      onSurfaceVariant: AppColors.textSecondary,
      surfaceContainer: AppColors.panel,
      surfaceContainerHigh: AppColors.panel,
      surfaceContainerHighest: AppColors.track,
      outline: AppColors.textSecondary,
      outlineVariant: AppColors.track,
      error: AppColors.alert,
      onError: AppColors.screen,
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: AppSpacing.l);
    const buttonSize = Size(AppSizes.control, AppSizes.control);
    final fieldShape = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadii.lg),
      borderSide: BorderSide.none,
    );
    return ThemeData(
      colorScheme: scheme,
      fontFamily: AppTypography.family,
      extensions: const [DeskColors.day],
      scaffoldBackgroundColor: scheme.surface,
      textTheme: AppTypography.textTheme,
      splashFactory: InkSparkle.splashFactory,
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonSize,
          padding: buttonPadding,
          shape: const StadiumBorder(),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: buttonSize,
          foregroundColor: scheme.onSurfaceVariant,
          shape: const StadiumBorder(),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: buttonSize,
          backgroundColor: scheme.surfaceContainer,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColors.text),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.ok
              : AppColors.track,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainer,
        contentPadding: const EdgeInsets.all(AppSpacing.m),
        border: fieldShape,
        focusedBorder: fieldShape.copyWith(
          borderSide: BorderSide(color: scheme.onSurface, width: 2),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.panel),
        ),
      ),
    );
  }
}
