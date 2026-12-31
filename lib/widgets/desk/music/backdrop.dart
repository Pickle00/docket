import 'dart:ui';

import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/song_model.dart';
import 'package:flutter/material.dart';

/// The cover, blurred and darkened, behind the song's pages and Home's tile.
class Backdrop extends StatelessWidget {
  const Backdrop({required this.cover, super.key});

  final CoverModel? cover;

  /// A tiny picture is enough for a blur, and much cheaper.
  static const int _decodeWidth = 48;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final jpeg = cover?.jpeg;
    return RepaintBoundary(
      child: ColoredBox(
        color: songPalette(cover, colors).surface,
        child: jpeg == null || colors.night
            ? const SizedBox.expand()
            : ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: DeskSizes.blur,
                        sigmaY: DeskSizes.blur,
                        tileMode: TileMode.clamp,
                      ),
                      child: Transform.scale(
                        scale: DeskSizes.backdropOverflow,
                        child: Image.memory(
                          jpeg,
                          fit: BoxFit.cover,
                          cacheWidth: _decodeWidth,
                          gaplessPlayback: true,
                          color: colors.screen.withValues(
                            alpha: 1 - DeskSizes.coverOpacity,
                          ),
                          colorBlendMode: BlendMode.dstOut,
                          errorBuilder: (_, _, _) => const SizedBox.expand(),
                        ),
                      ),
                    ),
                    ColoredBox(
                      color: colors.screen.withValues(
                        alpha: DeskSizes.shadeOpacity,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
