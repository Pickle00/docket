import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/music/backdrop.dart';
import 'package:docket/widgets/desk/music/lyrics_view.dart';
import 'package:docket/widgets/desk/music/player_view.dart';
import 'package:flutter/material.dart';

/// Player and lyrics, one above the other.
class MusicPage extends StatelessWidget {
  const MusicPage({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    if (desk.song == null) {
      return Center(
        child: Text(
          'Nothing is playing',
          style: DeskTypography.large.copyWith(
            color: DeskColors.of(context).secondary,
          ),
        ),
      );
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        Backdrop(cover: desk.cover),
        DeskPager(
          panel: DeskPanel.music,
          axis: Axis.vertical,
          dotsAlignment: Alignment.centerRight,
          dotsPadding: const EdgeInsets.only(right: DeskSizes.dotsRight),
          pages: [
            PlayerView(desk: desk),
            LyricsView(desk: desk),
          ],
        ),
      ],
    );
  }
}
