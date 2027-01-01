import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// Turns one sound or camera of the stream on and off. While off it is red,
/// crossed out, and says so.
class SourceButton extends StatelessWidget {
  const SourceButton({required this.source, required this.onTap, super.key});

  final StreamSourceModel source;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = StreamColors.of(context);
    final on = source.on;
    final paint = colors.scene(source.color);
    final start = on ? paint.start : colors.liveStart;
    final end = on ? paint.end : colors.liveEnd;
    Color tinted(Color base, double alpha) =>
        Color.alphaBlend(base.withValues(alpha: alpha), colors.tile);
    final radius = BorderRadius.circular(DeskSizes.sourceRadius);

    return Semantics(
      button: true,
      toggled: on,
      label: source.name,
      excludeSemantics: true,
      onTap: onTap,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              tinted(start, DeskSizes.sceneTintStart),
              tinted(end, DeskSizes.sceneTintEnd),
            ],
          ),
          border: on
              ? null
              : Border.all(
                  color: colors.liveStart.withValues(
                    alpha: DeskSizes.sourceOffEdgeOpacity,
                  ),
                  width: DeskSizes.sourceOffEdge,
                ),
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: DeskSizes.sourceGap,
              children: [
                Container(
                  width: DeskSizes.sourceBadge,
                  height: DeskSizes.sourceBadge,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [start, end]),
                  ),
                  child: _picture(on ? paint.onFill : colors.onSolid),
                ),
                Text(
                  on ? source.name : '${source.name} off',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DeskTypography.caption.copyWith(
                    color: on ? DeskColors.of(context).text : colors.offText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Music and the microphone have crossed pictures of their own.
  Widget _picture(Color color) {
    final crossed = switch (source.icon) {
      SceneIcon.music => DeskGlyph.musicOff,
      SceneIcon.mic => DeskGlyph.micOff,
      _ => null,
    };
    DeskIcon icon(DeskGlyph glyph, double size) =>
        DeskIcon(glyph, size: size, color: color);
    final plain = DeskGlyph.values.byName(source.icon.name);
    if (source.on) return icon(plain, DeskSizes.sourceIcon);
    if (crossed != null) return icon(crossed, DeskSizes.sourceIcon);
    return Stack(
      alignment: Alignment.center,
      children: [
        icon(plain, DeskSizes.sourceIcon),
        icon(DeskGlyph.slash, DeskSizes.sourceBadge),
      ],
    );
  }
}
