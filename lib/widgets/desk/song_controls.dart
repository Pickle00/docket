import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/widgets/desk/song_button.dart';
import 'package:flutter/material.dart';

/// Previous, play or pause, and next. The compact set fits beside a song's
/// title.
class SongControls extends StatelessWidget {
  const SongControls({required this.playing, this.compact = false, super.key});

  final bool playing;
  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    spacing: compact ? DeskSizes.controlGapCompact : DeskSizes.controlGap,
    children: [
      _skip(MusicCommand.previous),
      SongButton(
        command: MusicCommand.playPause,
        playing: playing,
        size: compact ? DeskSizes.button : DeskSizes.buttonLarge,
        iconSize: compact ? DeskSizes.buttonIcon : DeskSizes.buttonLargeIcon,
        filled: true,
      ),
      _skip(MusicCommand.next),
    ],
  );

  Widget _skip(MusicCommand command) => SongButton(
    command: command,
    playing: playing,
    iconSize: compact ? DeskSizes.buttonIcon : DeskSizes.skipIcon,
  );
}
