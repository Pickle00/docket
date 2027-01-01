import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/song_position.dart';
import 'package:flutter/material.dart';

/// The linear bar with the elapsed time and the length below it.
class SongProgress extends StatelessWidget {
  const SongProgress({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final palette = songPalette(desk.cover, colors);
    final length = desk.song?.durationMs ?? 0;
    final style = DeskTypography.caption.copyWith(color: palette.secondary);
    return RepaintBoundary(
      child: SongPosition(
        playback: desk.playback,
        durationMs: length,
        wait: (_) => AppMotion.progressStep,
        builder: (context, position) => Semantics(
          label:
              'Song position ${formatSongTime(position)} '
              'of ${formatSongTime(length)}',
          excludeSemantics: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: DeskSizes.dot,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                child: LinearProgressIndicator(
                  value: length > 0 ? position / length : 0,
                  minHeight: DeskSizes.progress,
                  color: colors.text,
                  backgroundColor: palette.track,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  stopIndicatorColor: colors.text.withAlpha(0),
                  trackGap: 0,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatSongTime(position), style: style),
                  Text(formatSongTime(length), style: style),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
