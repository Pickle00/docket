import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model.dart';
import 'package:docket/widgets/desk/ring_gauge.dart';
import 'package:flutter/material.dart';

/// Four small rings: the first page of the PC's half of Home.
class PcOverview extends StatelessWidget {
  const PcOverview({required this.pc, super.key});

  final ResourcesModel? pc;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      for (final row in [
        [PcResource.cpu, PcResource.gpu],
        [PcResource.memory, PcResource.disk],
      ])
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final resource in row)
              Expanded(
                child: _Gauge(resource: resource, pc: pc),
              ),
          ],
        ),
    ],
  );
}

class _Gauge extends StatelessWidget {
  const _Gauge({required this.resource, required this.pc});

  final PcResource resource;
  final ResourcesModel? pc;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final load = resourceLoad(resource, pc);
    final hot = isHot(resourceTemp(resource, pc));
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: DeskSizes.dotGap,
      children: [
        RingGauge(
          percent: load ?? 0,
          color: resourceColor(resource, colors),
          track: colors.track,
          size: DeskSizes.ringSmall,
          stroke: DeskSizes.ringSmallStroke,
          text: formatPercent(load),
          textStyle: DeskTypography.gauge.copyWith(color: colors.text),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            spacing: DeskSizes.dotGap,
            children: [
              Text(
                resource.label,
                style: DeskTypography.body.copyWith(color: colors.text),
              ),
              Text(
                resourceDetail(resource, pc),
                semanticsLabel: hot
                    ? '${resourceDetail(resource, pc)}, hot'
                    : null,
                style: DeskTypography.body.copyWith(
                  color: hot ? colors.alert : colors.secondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
