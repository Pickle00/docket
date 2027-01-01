import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/scene_colors.dart';
import 'package:flutter/material.dart';

/// The colors of one scene or source: its gradient, its large faded picture,
/// and what is drawn on the gradient.
typedef ScenePaint = ({Color start, Color end, Color mark, Color onFill});

/// Colors of the stream page: many by day, the one dim red by night.
@immutable
class StreamColors {
  const StreamColors._({
    required this.night,
    required this.tile,
    required this.liveStart,
    required this.liveEnd,
    required this.glowLive,
    required this.glowReady,
    required this.record,
    required this.recordIcon,
    required this.clip,
    required this.clipIcon,
    required this.go,
    required this.goIcon,
    required this.offText,
    required this.onSolid,
  });

  static const StreamColors day = StreamColors._(
    night: false,
    tile: Color(0xFF26262C),
    liveStart: Color(0xFFFF5E52),
    liveEnd: Color(0xFFE11D48),
    glowLive: Color(0xFFFF2D55),
    glowReady: Color(0xFF8B5CF6),
    record: Color(0xFFE5362C),
    recordIcon: Color(0xFFFF6B61),
    clip: Color(0xFFD97706),
    clipIcon: Color(0xFFFFB020),
    go: Color(0xFF16A34A),
    goIcon: Color(0xFF4ADE80),
    offText: Color(0xFFFF8A82),
    onSolid: AppColors.text,
  );

  static const StreamColors dark = StreamColors._(
    night: true,
    tile: AppColors.nightTrack,
    liveStart: AppColors.nightText,
    liveEnd: AppColors.nightText,
    glowLive: AppColors.nightText,
    glowReady: AppColors.nightSecondary,
    record: AppColors.nightText,
    recordIcon: AppColors.nightText,
    clip: AppColors.nightText,
    clipIcon: AppColors.nightText,
    go: AppColors.nightText,
    goIcon: AppColors.nightText,
    offText: AppColors.nightText,
    onSolid: AppColors.screen,
  );

  static StreamColors of(BuildContext context) =>
      DeskColors.of(context).night ? dark : day;

  final bool night;
  final Color tile;
  final Color liveStart;
  final Color liveEnd;
  final Color glowLive;
  final Color glowReady;
  final Color record;
  final Color recordIcon;
  final Color clip;
  final Color clipIcon;
  final Color go;
  final Color goIcon;
  final Color offText;

  /// For words and pictures on a full color.
  final Color onSolid;

  /// Lighter than this, a color needs dark words on it.
  static const double _light = 0.55;
  static const double _markLift = 0.45;

  ScenePaint scene(int color) {
    if (night) {
      return (
        start: AppColors.nightText,
        end: AppColors.nightText,
        mark: AppColors.nightText,
        onFill: AppColors.screen,
      );
    }
    final start = Color(0xFF000000 | color);
    final preset = SceneColors.presets
        .where((preset) => preset.$1 == color)
        .firstOrNull;
    final end = preset == null
        ? Color.lerp(start, AppColors.text, SceneColors.customLift)!
        : Color(0xFF000000 | preset.$2);
    return (
      start: start,
      end: end,
      mark: Color.lerp(start, AppColors.text, _markLift)!,
      onFill: start.computeLuminance() > _light
          ? AppColors.screen
          : AppColors.text,
    );
  }
}
