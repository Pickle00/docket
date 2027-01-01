import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/widgets/desk/plain_lyrics.dart';
import 'package:docket/widgets/desk/song_controls.dart';
import 'package:docket/widgets/desk/song_cover.dart';
import 'package:docket/widgets/desk/song_heading.dart';
import 'package:docket/widgets/desk/song_progress.dart';
import 'package:docket/widgets/desk/synced_lyrics.dart';
import 'package:flutter/material.dart';

/// The lyrics with most of the screen to themselves.
class LyricsView extends StatelessWidget {
  const LyricsView({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final secondary = songPalette(desk.cover, colors).secondary;
    return Padding(
      // The song's times clear the buttons in the bottom corners.
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.marginBesideDots,
        DeskSizes.tilePadding,
        DeskSizes.marginBesideDots,
        DeskSizes.marginBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            spacing: DeskSizes.badgeGap,
            children: [
              SongCover(
                cover: desk.cover,
                size: DeskSizes.coverSmall,
                radius: DeskSizes.coverSmallRadius,
              ),
              Expanded(
                child: SongHeading(
                  desk: desk,
                  titleStyle: DeskTypography.title,
                  artistStyle: DeskTypography.body,
                ),
              ),
              if (desk.lyrics?.kind == LyricsKind.plain)
                Text(
                  'Not synced, scroll to read',
                  style: DeskTypography.body.copyWith(color: secondary),
                ),
              SongControls(
                playing: desk.playback?.playing ?? false,
                compact: true,
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: DeskSizes.tileGap),
              child: _lyrics(colors, secondary),
            ),
          ),
          SongProgress(desk: desk),
        ],
      ),
    );
  }

  Widget _lyrics(DeskColors colors, Color secondary) {
    final other = DeskTypography.large.copyWith(color: secondary);
    final lyrics = desk.lyrics;
    return switch (lyrics?.kind) {
      LyricsKind.synced => SyncedLyrics(
        desk: desk,
        showPrevious: true,
        currentStyle: DeskTypography.lyricLarge.copyWith(color: colors.text),
        otherStyle: other,
        gap: DeskSizes.badgeGap,
      ),
      LyricsKind.plain => PlainLyrics(
        lines: lyrics!.lines,
        style: DeskTypography.large.copyWith(color: colors.text),
        gap: DeskSizes.badgeGap,
      ),
      LyricsKind.none => Center(
        child: Text('No lyrics for this song', style: other),
      ),
      null => Center(child: Text('Looking for lyrics', style: other)),
    };
  }
}
