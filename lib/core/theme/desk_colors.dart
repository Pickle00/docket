import 'package:docket/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Colors of the desk display: many by day, a single dim red by night.
@immutable
class DeskColors extends ThemeExtension<DeskColors> {
  const DeskColors({
    required this.night,
    required this.screen,
    required this.panel,
    required this.track,
    required this.text,
    required this.secondary,
    required this.cpu,
    required this.gpu,
    required this.memory,
    required this.disk,
    required this.network,
    required this.minutes,
    required this.alert,
  });

  static const DeskColors day = DeskColors(
    night: false,
    screen: AppColors.screen,
    panel: AppColors.panel,
    track: AppColors.track,
    text: AppColors.text,
    secondary: AppColors.textSecondary,
    cpu: AppColors.cpu,
    gpu: AppColors.gpu,
    memory: AppColors.memory,
    disk: AppColors.disk,
    network: AppColors.network,
    minutes: AppColors.minutes,
    alert: AppColors.alert,
  );

  static const DeskColors dark = DeskColors(
    night: true,
    screen: AppColors.screen,
    panel: AppColors.nightPanel,
    track: AppColors.nightTrack,
    text: AppColors.nightText,
    secondary: AppColors.nightSecondary,
    cpu: AppColors.nightText,
    gpu: AppColors.nightText,
    memory: AppColors.nightText,
    disk: AppColors.nightText,
    network: AppColors.nightText,
    minutes: AppColors.nightText,
    alert: AppColors.nightText,
  );

  static DeskColors of(BuildContext context) =>
      Theme.of(context).extension<DeskColors>() ?? day;

  final bool night;
  final Color screen;
  final Color panel;
  final Color track;
  final Color text;
  final Color secondary;
  final Color cpu;
  final Color gpu;
  final Color memory;
  final Color disk;
  final Color network;
  final Color minutes;
  final Color alert;

  @override
  DeskColors copyWith() => this;

  @override
  DeskColors lerp(DeskColors? other, double t) =>
      other == null || t < 0.5 ? this : other;
}
