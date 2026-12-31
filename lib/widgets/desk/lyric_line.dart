import 'dart:ui';

import 'package:flutter/material.dart';

/// One line of a song, wrapped once at the size it has while being sung. Beside
/// the sung line it is the same rows drawn smaller, so its line breaks never
/// move. `emphasis` is 0 beside that line and 1 on it.
class LyricLine extends StatelessWidget {
  const LyricLine({
    required this.text,
    required this.emphasis,
    required this.width,
    required this.currentStyle,
    required this.otherStyle,
    super.key,
  });

  final String text;
  final double emphasis;
  final double width;
  final TextStyle currentStyle;

  /// Gives the size and colour of a line beside the sung one.
  final TextStyle otherStyle;

  /// A long line wraps this far before it is cut off.
  static const int rows = 3;

  @override
  Widget build(BuildContext context) => Transform.scale(
    scale: lerpDouble(
      otherStyle.fontSize! / currentStyle.fontSize!,
      1,
      emphasis,
    ),
    alignment: Alignment.topLeft,
    child: SizedBox(
      width: width,
      child: Text(
        text,
        maxLines: rows,
        overflow: TextOverflow.ellipsis,
        style: currentStyle.copyWith(
          color: Color.lerp(otherStyle.color, currentStyle.color, emphasis),
        ),
      ),
    ),
  );
}
