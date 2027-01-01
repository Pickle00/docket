import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/scene_colors.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// Says why there is nothing to control.
class StreamMessage extends StatelessWidget {
  const StreamMessage({required this.phase, super.key});

  final StreamPhase phase;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final stream = StreamColors.of(context);
    final refused = phase == StreamPhase.refused;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.alphaBlend(
              stream.glowReady.withValues(alpha: DeskSizes.tintOpacity),
              colors.panel,
            ),
            colors.panel,
          ],
        ),
      ),
      child: Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: DeskSizes.sectionGap,
            children: [
              DeskIcon(
                DeskGlyph.broadcast,
                size: DeskSizes.streamMessageIcon,
                color: stream.scene(SceneColors.violet).mark,
              ),
              Text(
                refused ? 'OBS said no' : "OBS isn't open",
                style: DeskTypography.heading.copyWith(color: colors.text),
              ),
              Text(
                refused
                    ? 'Set up OBS again in Docket on your PC.'
                    : 'Open OBS on your PC. Docket connects on its own.',
                style: DeskTypography.body.copyWith(color: colors.secondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
