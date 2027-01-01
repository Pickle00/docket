import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/glide.dart';
import 'package:docket/widgets/desk/ring_gauge.dart';
import 'package:flutter/material.dart';

/// One ring inside the other, each marked with its icon at the top.
class NestedRings extends StatelessWidget {
  const NestedRings({required this.pc, super.key});

  final ResourcesModel? pc;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    Widget ring(int index, PcResource resource) {
      final color = resourceColor(resource, colors);
      return Positioned.fill(
        top: index * DeskSizes.nestedStep,
        left: index * DeskSizes.nestedStep,
        right: index * DeskSizes.nestedStep,
        bottom: index * DeskSizes.nestedStep,
        child: Glide(
          value: (resourceLoad(resource, pc) ?? 0) / 100,
          builder: (_, share, child) => CustomPaint(
            painter: RingPainter(
              share: share,
              color: color,
              track: color.withValues(alpha: DeskSizes.tintOpacity),
              stroke: DeskSizes.nestedStroke,
            ),
            child: child,
          ),
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              height: DeskSizes.nestedStroke,
              child: Center(
                child: DeskIcon(
                  DeskGlyph.values.byName(resource.name),
                  size: DeskSizes.iconSmall,
                  color: colors.screen,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return ExcludeSemantics(
      // The list beside the rings says the same in words.
      child: SizedBox.square(
        dimension: DeskSizes.nestedRings,
        child: Stack(
          children: [
            for (final (index, resource) in PcResource.values.indexed)
              ring(index, resource),
          ],
        ),
      ),
    );
  }
}
