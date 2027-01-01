import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:flutter/material.dart';

/// The title with the artist below it, each on one line.
class SongHeading extends StatelessWidget {
  const SongHeading({
    required this.desk,
    required this.titleStyle,
    required this.artistStyle,
    super.key,
  });

  final DeskModel desk;
  final TextStyle titleStyle;
  final TextStyle artistStyle;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          desk.song?.title ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: titleStyle.copyWith(color: colors.text),
        ),
        Text(
          desk.song?.artist ?? '',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: artistStyle.copyWith(
            color: songPalette(desk.cover, colors).secondary,
          ),
        ),
      ],
    );
  }
}
