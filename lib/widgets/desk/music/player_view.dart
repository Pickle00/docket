import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/desk_model.dart';
import 'package:docket/models/lyrics_model.dart';
import 'package:docket/models/song_model.dart';
import 'package:docket/widgets/desk/song_button.dart';
import 'package:docket/widgets/desk/song_cover.dart';
import 'package:docket/widgets/desk/song_heading.dart';
import 'package:docket/widgets/desk/song_progress.dart';
import 'package:flutter/material.dart';

/// The cover with the progress and the controls beside it.
class PlayerView extends StatelessWidget {
  const PlayerView({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final noLyrics = desk.lyrics?.kind == LyricsKind.none;
    final playing = desk.playback?.playing ?? false;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DeskSizes.margin),
      child: Row(
        children: [
          SongCover(
            cover: desk.cover,
            size: noLyrics ? DeskSizes.coverPageLarge : DeskSizes.coverPage,
            radius: DeskSizes.coverPageRadius,
          ),
          SizedBox(
            width: noLyrics ? DeskSizes.cardGap * 2 : DeskSizes.playerGap,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: DeskSizes.cardGap),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: DeskSizes.sectionGap,
                children: [
                  SongHeading(
                    desk: desk,
                    titleStyle: DeskTypography.heading,
                    artistStyle: DeskTypography.large,
                  ),
                  if (noLyrics)
                    Text(
                      'No lyrics for this song',
                      style: DeskTypography.body.copyWith(
                        color: songPalette(desk.cover, colors).secondary,
                      ),
                    ),
                  SongProgress(desk: desk),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: DeskSizes.controlGap,
                    children: [
                      _skip(MusicCommand.previous, playing),
                      SongButton(
                        command: MusicCommand.playPause,
                        playing: playing,
                        size: DeskSizes.buttonLarge,
                        iconSize: DeskSizes.buttonLargeIcon,
                        filled: true,
                      ),
                      _skip(MusicCommand.next, playing),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _skip(MusicCommand command, bool playing) => SongButton(
    command: command,
    playing: playing,
    iconSize: DeskSizes.skipIcon,
  );
}
