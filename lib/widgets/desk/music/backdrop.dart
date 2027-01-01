import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/blur_utils.dart';
import 'package:docket/core/utils/song_palette.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:flutter/material.dart';

/// The cover, blurred and darkened, behind the song's pages and Home's tile.
class Backdrop extends StatelessWidget {
  const Backdrop({required this.cover, super.key});

  final CoverModel? cover;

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
                    Transform.scale(
                      scale: DeskSizes.backdropOverflow,
                      child: LayoutBuilder(
                        builder: (_, constraints) => _BlurredCover(
                          jpeg: jpeg,
                          side: max(
                            constraints.maxWidth,
                            constraints.maxHeight,
                          ),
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

/// Blurs the cover when it or the room changes, and only draws the result
/// otherwise.
class _BlurredCover extends StatefulWidget {
  const _BlurredCover({required this.jpeg, required this.side});

  final Uint8List jpeg;

  /// The longer side of the area to fill.
  final double side;

  @override
  State<_BlurredCover> createState() => _BlurredCoverState();
}

class _BlurredCoverState extends State<_BlurredCover> {
  /// A tiny picture is enough for a blur, and much cheaper.
  static const int _width = 96;

  ui.Image? _picture;

  /// Counts the blurs asked for, so that a late one is thrown away.
  int _asked = 0;

  @override
  void initState() {
    super.initState();
    _blur();
  }

  @override
  void didUpdateWidget(_BlurredCover old) {
    super.didUpdateWidget(old);
    if (!identical(old.jpeg, widget.jpeg) || old.side != widget.side) _blur();
  }

  /// The one before stays on screen until the new one is ready.
  Future<void> _blur() async {
    final asked = ++_asked;
    ui.Image? picture;
    try {
      picture = await blurredCopy(
        widget.jpeg,
        width: _width,
        // The same softness on screen, whatever size the copy is drawn at.
        sigma:
            DeskSizes.blur *
            _width /
            (widget.side * DeskSizes.backdropOverflow),
      );
    } on Exception {
      // Not a picture after all, so only the plain color shows.
      picture = null;
    }
    if (!mounted || asked != _asked) return picture?.dispose();
    setState(() {
      _picture?.dispose();
      _picture = picture;
    });
  }

  @override
  void dispose() {
    _picture?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RawImage(
    image: _picture,
    fit: BoxFit.cover,
    filterQuality: FilterQuality.medium,
    opacity: const AlwaysStoppedAnimation(DeskSizes.coverOpacity),
  );
}
