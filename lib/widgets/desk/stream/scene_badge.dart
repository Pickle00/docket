import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// The small picture of a scene or source on its color.
class SceneBadge extends StatelessWidget {
  const SceneBadge({
    required this.icon,
    required this.color,
    required this.size,
    required this.radius,
    this.inverted = false,
    super.key,
  });

  final SceneIcon icon;
  final int color;
  final double size;
  final double radius;

  /// A colored picture on white, for the scene that is live.
  final bool inverted;

  static const double _iconShare = 0.58;

  @override
  Widget build(BuildContext context) {
    final paint = StreamColors.of(context).scene(color);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        color: inverted ? paint.onFill : null,
        gradient: inverted
            ? null
            : LinearGradient(colors: [paint.start, paint.end]),
      ),
      child: DeskIcon(
        DeskGlyph.values.byName(icon.name),
        size: size * _iconShare,
        color: inverted ? paint.start : paint.onFill,
      ),
    );
  }
}
