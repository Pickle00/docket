import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:flutter/material.dart';

/// The cover, or an empty square while there is none.
class SongCover extends StatelessWidget {
  const SongCover({
    required this.cover,
    required this.size,
    required this.radius,
    super.key,
  });

  final CoverModel? cover;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final jpeg = cover?.jpeg;
    final empty = ColoredBox(color: songPalette(cover, colors).track);
    Widget picture = jpeg == null
        ? empty
        : Image.memory(
            jpeg,
            fit: BoxFit.cover,
            gaplessPlayback: true,
            cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
            semanticLabel: 'Cover of the song',
            errorBuilder: (_, _, _) => empty,
          );
    if (colors.night && jpeg != null) {
      picture = ColorFiltered(colorFilter: nightFilter(colors), child: picture);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox.square(
        dimension: size,
        child: AnimatedSwitcher(
          duration: AppMotion.medium,
          child: KeyedSubtree(
            key: ValueKey(cover?.songId),
            child: SizedBox.expand(child: picture),
          ),
        ),
      ),
    );
  }
}
