import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/pc/load_graph.dart';
import 'package:flutter/material.dart';

/// Name, detail, the last minute, and the load of one resource.
class ResourceRow extends StatelessWidget {
  const ResourceRow({required this.resource, required this.history, super.key});

  final PcResource resource;
  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final pc = history.lastOrNull?.resources;
    final color = resourceColor(resource, colors);
    final load = resourceLoad(resource, pc);
    return MergeSemantics(
      child: Row(
        children: [
          Container(
            width: DeskSizes.badge,
            height: DeskSizes.badge,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: DeskSizes.tintOpacity),
              shape: BoxShape.circle,
            ),
            child: DeskIcon(
              DeskGlyph.values.byName(resource.name),
              size: DeskSizes.icon,
              color: color,
            ),
          ),
          const SizedBox(width: DeskSizes.badgeGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resource.label,
                  style: DeskTypography.title.copyWith(color: colors.text),
                ),
                Text(
                  resourceLongDetail(resource, pc),
                  maxLines: 1,
                  style: DeskTypography.body.copyWith(
                    color: isHot(resourceTemp(resource, pc))
                        ? colors.alert
                        : colors.secondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: DeskSizes.sparkWidth,
            height: DeskSizes.sparkHeight,
            child: LoadGraph(
              points: graphPoints(
                history,
                (reading) => resourceLoad(resource, reading),
              ),
              ceiling: 100,
              color: color,
              stroke: DeskSizes.sparkStroke,
              marker: true,
            ),
          ),
          SizedBox(
            width: DeskSizes.readingWidth + DeskSizes.badgeGap,
            child: Text.rich(
              TextSpan(
                text: load == null ? missing : '${load.round()}',
                style: DeskTypography.heading.copyWith(color: colors.text),
                children: [
                  TextSpan(
                    text: '%',
                    style: DeskTypography.title.copyWith(
                      color: colors.secondary,
                    ),
                  ),
                ],
              ),
              textAlign: TextAlign.right,
              maxLines: 1,
              softWrap: false,
            ),
          ),
        ],
      ),
    );
  }
}
