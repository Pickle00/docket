import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A button that asks the PC to do something with the song.
class SongButton extends StatelessWidget {
  const SongButton({
    required this.command,
    required this.playing,
    this.size = DeskSizes.button,
    this.iconSize = DeskSizes.buttonIcon,
    this.filled = false,
    super.key,
  });

  final MusicCommand command;
  final bool playing;
  final double size;
  final double iconSize;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final (glyph, label) = switch (command) {
      MusicCommand.previous => (DeskGlyph.previous, 'Previous song'),
      MusicCommand.next => (DeskGlyph.next, 'Next song'),
      MusicCommand.playPause =>
        playing ? (DeskGlyph.pause, 'Pause') : (DeskGlyph.play, 'Play'),
    };
    return IconButton(
      tooltip: label,
      onPressed: () => context.read<DeskBloc>().add(
        DeskEvent.controlPressed(command: command),
      ),
      style: IconButton.styleFrom(
        fixedSize: Size.square(size),
        padding: EdgeInsets.zero,
        backgroundColor: filled ? colors.text : colors.text.withAlpha(0),
      ),
      icon: DeskIcon(
        glyph,
        size: iconSize,
        color: filled ? colors.screen : colors.text,
      ),
    );
  }
}
