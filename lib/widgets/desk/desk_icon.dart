import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum DeskGlyph {
  play,
  pause,
  previous,
  next,
  cpu,
  gpu,
  memory,
  disk,
  down,
  up,
  volume,
  muted,
  close,
  mic,
  micOff,

  /// A line across an app's icon while it is muted.
  slash,

  // Scenes and sources of OBS, named as [SceneIcon] names them.
  gamepad,
  chat,
  cup,
  hourglass,
  image,
  music,
  camera,
  monitor,
  star,
  heart,
  headphones,

  // The stream page.
  stop,
  record,
  clip,
  broadcast,
  check,
  mixer,
  musicOff,
}

/// One of the icons from the Figma file.
class DeskIcon extends StatelessWidget {
  const DeskIcon(
    this.glyph, {
    required this.size,
    required this.color,
    super.key,
  });

  final DeskGlyph glyph;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/icons/${glyph.name}.svg',
    width: size,
    height: size,
    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
  );
}
