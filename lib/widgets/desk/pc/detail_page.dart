import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/ring_gauge.dart';
import 'package:flutter/material.dart';

/// The layout of one resource's page: a large ring, and details beside it.
class DetailPage extends StatelessWidget {
  const DetailPage({
    required this.resource,
    required this.pc,
    required this.corner,
    required this.children,
    super.key,
  });

  final PcResource resource;
  final ResourcesModel? pc;

  /// The reading at the right of the heading.
  final String corner;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final load = resourceLoad(resource, pc);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.margin,
        DeskSizes.marginTop,
        DeskSizes.marginBesideDots,
        DeskSizes.marginBottom,
      ),
      child: Row(
        children: [
          RingGauge(
            percent: load ?? 0,
            color: resourceColor(resource, colors),
            track: colors.track,
            size: DeskSizes.ringLarge,
            stroke: DeskSizes.ringLargeStroke,
            text: formatPercent(load),
            textStyle: DeskTypography.hero.copyWith(color: colors.text),
          ),
          const SizedBox(width: DeskSizes.detailsGap),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: DeskSizes.detailsWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: DeskSizes.cardGap,
                  children: [_heading(colors), ...children],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(DeskColors colors) => Row(
    spacing: DeskSizes.badgeGap,
    children: [
      DeskIcon(
        DeskGlyph.values.byName(resource.name),
        size: DeskSizes.iconLarge,
        color: colors.text,
      ),
      Expanded(
        child: Semantics(
          header: true,
          child: Text(
            resource.label,
            style: DeskTypography.heading.copyWith(color: colors.text),
          ),
        ),
      ),
      Text(
        corner,
        style: DeskTypography.heading.copyWith(
          color: isHot(resourceTemp(resource, pc))
              ? colors.alert
              : colors.secondary,
        ),
      ),
    ],
  );
}

/// Labels with their values side by side.
class StatRow extends StatelessWidget {
  const StatRow({required this.stats, super.key});

  final List<({String label, String value, Color? key})> stats;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final stat in stats)
          MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: DeskSizes.dotGap,
                  children: [
                    if (stat.key case final key?)
                      Container(
                        width: DeskSizes.keyDot,
                        height: DeskSizes.keyDot,
                        decoration: BoxDecoration(
                          color: key,
                          shape: BoxShape.circle,
                        ),
                      ),
                    Text(
                      stat.label,
                      style: DeskTypography.body.copyWith(
                        color: colors.secondary,
                      ),
                    ),
                  ],
                ),
                Text(
                  stat.value,
                  style: DeskTypography.title.copyWith(color: colors.text),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
