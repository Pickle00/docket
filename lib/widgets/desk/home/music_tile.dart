import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/widgets/desk/music/backdrop.dart';
import 'package:docket/widgets/desk/plain_lyrics.dart';
import 'package:docket/widgets/desk/song_button.dart';
import 'package:docket/widgets/desk/song_cover.dart';
import 'package:docket/widgets/desk/song_heading.dart';
import 'package:docket/widgets/desk/song_progress.dart';
import 'package:docket/widgets/desk/synced_lyrics.dart';
import 'package:flutter/material.dart';

/// The song's half of Home.
class MusicTile extends StatelessWidget {
  const MusicTile({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final palette = songPalette(desk.cover, colors);
    return ClipRRect(
      borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Backdrop(cover: desk.song == null ? null : desk.cover),
          // Above the picture, so that the play button's ripple shows.
          Material(
            type: MaterialType.transparency,
            child: Padding(
              padding: const EdgeInsets.all(DeskSizes.tilePadding),
              child: desk.song == null
                  ? Center(
                      child: Text(
                        'Nothing is playing',
                        style: DeskTypography.body.copyWith(
                          color: colors.secondary,
                        ),
                      ),
                    )
                  : desk.lyrics?.kind == LyricsKind.none
                  ? _withoutLyrics(colors)
                  : _withLyrics(colors, palette),
            ),
          ),
        ],
      ),
    );
  }

  Widget _withLyrics(DeskColors colors, SongPalette palette) {
    final lyrics = desk.lyrics;
    final secondary = DeskTypography.body.copyWith(color: palette.secondary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SongCover(
              cover: desk.cover,
              size: DeskSizes.coverTile,
              radius: DeskSizes.coverTileRadius,
            ),
            const SizedBox(width: DeskSizes.tileGap),
            Expanded(
              child: SongHeading(
                desk: desk,
                titleStyle: DeskTypography.title,
                artistStyle: DeskTypography.body,
              ),
            ),
            const SizedBox(width: DeskSizes.dotGap),
            _playButton(),
          ],
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: DeskSizes.tileGap),
            child: Align(
              alignment: Alignment.centerLeft,
              child: switch (lyrics?.kind) {
                LyricsKind.synced => SyncedLyrics(
                  desk: desk,
                  currentStyle: DeskTypography.lyric.copyWith(
                    color: colors.text,
                  ),
                  otherStyle: secondary,
                  gap: DeskSizes.tileGap,
                ),
                LyricsKind.plain => PlainLyrics(
                  lines: lyrics!.lines,
                  style: DeskTypography.body.copyWith(color: colors.text),
                  gap: DeskSizes.dotGap,
                ),
                _ => const SizedBox.shrink(),
              },
            ),
          ),
        ),
        SongProgress(desk: desk),
      ],
    );
  }

  /// A larger cover takes the room the lyrics would have had.
  Widget _withoutLyrics(DeskColors colors) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SongCover(
              cover: desk.cover,
              size: DeskSizes.coverTileLarge,
              radius: DeskSizes.coverTileLargeRadius,
            ),
            Expanded(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: DeskSizes.cardGap,
                    bottom: DeskSizes.cardGap,
                  ),
                  child: Text(
                    'No lyrics for this song',
                    style: DeskTypography.caption.copyWith(
                      color: songPalette(desk.cover, colors).secondary,
                    ),
                  ),
                ),
              ),
            ),
            _playButton(),
          ],
        ),
      ),
      SongHeading(
        desk: desk,
        titleStyle: DeskTypography.heading,
        artistStyle: DeskTypography.body,
      ),
      const SizedBox(height: DeskSizes.tileGap),
      SongProgress(desk: desk),
    ],
  );

  Widget _playButton() => SongButton(
    command: MusicCommand.playPause,
    playing: desk.playback?.playing ?? false,
    filled: true,
  );
}
