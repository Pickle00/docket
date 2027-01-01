import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// A button under the stream's time: a tint of its color, or full of it while
/// it is doing something.
class StreamButton extends StatelessWidget {
  const StreamButton({
    required this.label,
    required this.glyph,
    required this.color,
    required this.iconColor,
    required this.onTap,
    this.solid = false,
    super.key,
  });

  final String label;
  final DeskGlyph glyph;
  final Color color;
  final Color iconColor;
  final bool solid;

  /// Null to show the button dimmed.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(DeskSizes.streamButtonRadius);
    return Opacity(
      opacity: onTap == null && !solid ? DeskSizes.disabledOpacity : 1,
      child: Material(
        color: solid ? color : color.withValues(alpha: DeskSizes.tintOpacity),
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: StreamButtonFace(
            label: label,
            glyph: glyph,
            iconColor: solid ? StreamColors.of(context).onSolid : iconColor,
            textColor: solid
                ? StreamColors.of(context).onSolid
                : DeskColors.of(context).text,
          ),
        ),
      ),
    );
  }
}

class StreamButtonFace extends StatelessWidget {
  const StreamButtonFace({
    required this.label,
    required this.glyph,
    required this.iconColor,
    required this.textColor,
    super.key,
  });

  final String label;
  final DeskGlyph glyph;
  final Color iconColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: DeskSizes.streamButton,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: DeskSizes.streamButtonGap,
      children: [
        DeskIcon(glyph, size: DeskSizes.streamButtonIcon, color: iconColor),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: DeskTypography.caption.copyWith(color: textColor),
        ),
      ],
    ),
  );
}
