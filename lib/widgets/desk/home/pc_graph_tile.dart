import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/pc/load_graph.dart';
import 'package:flutter/material.dart';

/// One resource in its color: how busy it is, and the last minute below.
class PcGraphTile extends StatelessWidget {
  const PcGraphTile({required this.resource, required this.history, super.key});

  final PcResource resource;
  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final color = resourceColor(resource, colors);
    return MergeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DeskSizes.graphTileRadius),
        child: ColoredBox(
          color: color.withValues(alpha: DeskSizes.graphTileTint),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: DeskSizes.graphTileHistory,
                child: LoadGraph(
                  points: graphPoints(
                    history,
                    (pc) => resourceLoad(resource, pc),
                  ),
                  ceiling: 100,
                  color: color,
                  stroke: DeskSizes.sparkStroke,
                  filled: true,
                  fading: true,
                ),
              ),
              _words(colors, color),
            ],
          ),
        ),
      ),
    );
  }

  Widget _words(DeskColors colors, Color color) {
    final pc = history.lastOrNull?.resources;
    final load = resourceLoad(resource, pc);
    final detail = _detail();
    final hot = isHot(resourceTemp(resource, pc));
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.graphTilePadding,
        DeskSizes.graphTilePaddingTop,
        DeskSizes.graphTilePadding,
        0,
      ),
      // Large text shrinks to fit rather than being cut off.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topLeft,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: DeskSizes.dotGap,
              children: [
                DeskIcon(
                  DeskGlyph.values.byName(resource.name),
                  size: DeskSizes.iconSmall,
                  color: colors.text,
                ),
                Text(
                  resource.label,
                  style: DeskTypography.tileName.copyWith(color: colors.text),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  load == null ? missing : '${load.round()}',
                  style: DeskTypography.tileValue.copyWith(color: colors.text),
                ),
                if (load != null)
                  Text(
                    '%',
                    style: DeskTypography.tileUnit.copyWith(color: color),
                  ),
              ],
            ),
            Text(
              detail,
              semanticsLabel: hot ? '$detail, hot' : null,
              style: DeskTypography.caption.copyWith(
                color: hot ? colors.alert : colors.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A temperature, or how much is taken up.
  String _detail() {
    final text = resourceDetail(resource, history.lastOrNull?.resources);
    return switch (resource) {
      PcResource.cpu || PcResource.gpu => text,
      PcResource.memory ||
      PcResource.disk => text == missing ? text : '$text used',
    };
  }
}
