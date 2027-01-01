import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// "Live" in red, or "Offline".
class LivePill extends StatelessWidget {
  const LivePill({required this.live, super.key});

  final bool live;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final stream = StreamColors.of(context);
    final words = live ? stream.onSolid : colors.text;
    return Container(
      height: DeskSizes.pillHeight,
      padding: const EdgeInsets.symmetric(horizontal: DeskSizes.pillPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        color: live ? null : colors.text.withValues(alpha: DeskSizes.pillTint),
        gradient: live
            ? LinearGradient(colors: [stream.liveStart, stream.liveEnd])
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: DeskSizes.pillGap,
        children: [
          CircleAvatar(
            radius: DeskSizes.pillDot / 2,
            backgroundColor: live ? words : colors.secondary,
          ),
          Text(
            live ? 'Live' : 'Offline',
            style: DeskTypography.body.copyWith(color: words),
          ),
        ],
      ),
    );
  }
}

/// How long OBS has been recording.
class RecordingPill extends StatelessWidget {
  const RecordingPill({required this.recordingMs, this.height, super.key});

  final int recordingMs;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Container(
      height: height ?? DeskSizes.pillHeight,
      padding: const EdgeInsets.symmetric(horizontal: DeskSizes.pillPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        color: colors.text.withValues(alpha: DeskSizes.pillTint),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: DeskSizes.pillGap,
        children: [
          Container(
            width: DeskSizes.pillDot,
            height: DeskSizes.pillDot,
            decoration: BoxDecoration(
              color: StreamColors.of(context).liveStart,
              borderRadius: BorderRadius.circular(DeskSizes.recordingMark),
            ),
          ),
          Text(
            'Rec ${formatSongTime(recordingMs)}',
            style: DeskTypography.caption.copyWith(color: colors.text),
          ),
        ],
      ),
    );
  }
}

/// Opens the OBS volume mixer.
class MixerButton extends StatelessWidget {
  const MixerButton({required this.onPressed, super.key});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: colors.text.withValues(alpha: DeskSizes.pillTint),
        foregroundColor: colors.text,
        minimumSize: const Size(0, DeskSizes.pillHeight),
        padding: const EdgeInsets.symmetric(horizontal: DeskSizes.pillPadding),
        tapTargetSize: MaterialTapTargetSize.padded,
        visualDensity: VisualDensity.standard,
      ),
      icon: DeskIcon(
        DeskGlyph.mixer,
        size: DeskSizes.mixerIcon,
        color: colors.text,
      ),
      label: const Text('Mixer', style: DeskTypography.caption),
    );
  }
}
