import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:flutter/material.dart';

/// An app's icon from the PC, or a plain window while there is none. The app's
/// name is always beside it, so a screen reader skips the picture.
class AppIcon extends StatelessWidget {
  const AppIcon({required this.icon, required this.size, super.key});

  final AppIconModel? icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final plain = Icon(Icons.web_asset_rounded, size: size, color: colors.text);
    final png = icon?.png;
    if (png == null) return plain;
    final picture = Image.memory(
      png,
      width: size,
      height: size,
      cacheWidth: (size * MediaQuery.devicePixelRatioOf(context)).round(),
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
      excludeFromSemantics: true,
      errorBuilder: (_, _, _) => plain,
    );
    return colors.night
        ? ColorFiltered(colorFilter: nightFilter(colors), child: picture)
        : picture;
  }
}
