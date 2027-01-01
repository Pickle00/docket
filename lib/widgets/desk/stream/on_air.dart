import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:flutter/material.dart';

/// The red line at the top of the stream page while live.
class OnAirBar extends StatelessWidget {
  const OnAirBar({super.key});

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: Align(
      alignment: Alignment.topCenter,
      child: Container(
        margin: const EdgeInsets.only(top: DeskSizes.onAirTop),
        width: DeskSizes.onAirWidth,
        height: DeskSizes.onAirHeight,
        decoration: BoxDecoration(
          color: StreamColors.of(context).liveStart,
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
      ),
    ),
  );
}

/// The stream's time, hanging from the top of every other page while live.
class LiveTab extends StatelessWidget {
  const LiveTab({required this.liveMs, super.key});

  final int liveMs;

  @override
  Widget build(BuildContext context) {
    final colors = StreamColors.of(context);
    return IgnorePointer(
      child: Align(
        alignment: Alignment.topCenter,
        child: Semantics(
          label: 'Live for ${formatSongTime(liveMs)}',
          excludeSemantics: true,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DeskSizes.pillPadding,
            ),
            decoration: BoxDecoration(
              color: colors.liveStart,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(DeskSizes.liveTabRadius),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: DeskSizes.pillGap,
              children: [
                CircleAvatar(
                  radius: DeskSizes.pillDot / 2,
                  backgroundColor: colors.onSolid,
                ),
                Text(
                  formatSongTime(liveMs),
                  style: DeskTypography.caption.copyWith(color: colors.onSolid),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
