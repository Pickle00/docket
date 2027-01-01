import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/pc/detail_page.dart';
import 'package:docket/widgets/desk/pc/load_graph.dart';
import 'package:flutter/material.dart';

/// The page of the processor or of the graphics card.
class ProcessorView extends StatelessWidget {
  const ProcessorView({
    required this.resource,
    required this.history,
    super.key,
  });

  /// [PcResource.cpu] or [PcResource.gpu].
  final PcResource resource;
  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final pc = history.lastOrNull?.resources;
    final points = graphPoints(
      history,
      (reading) => resourceLoad(resource, reading),
    );
    final caption = DeskTypography.caption.copyWith(color: colors.secondary);
    return DetailPage(
      resource: resource,
      pc: pc,
      corner: formatTemp(resourceTemp(resource, pc)),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: DeskSizes.dotGap,
          children: [
            SizedBox(
              height: DeskSizes.graphHeight,
              child: RepaintBoundary(
                child: LoadGraph(
                  points: points,
                  ceiling: 100,
                  color: resourceColor(resource, colors),
                  filled: true,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Last 60 seconds', style: caption),
                Text(
                  'Peak ${formatPercent(points.isEmpty ? null : peakOf(points))}',
                  style: caption,
                ),
              ],
            ),
          ],
        ),
        StatRow(stats: _stats(pc)),
      ],
    );
  }

  List<({String label, String value, Color? key})> _stats(ResourcesModel? pc) =>
      resource == PcResource.cpu
      ? [
          (label: 'Clock', value: formatClock(pc?.cpu.clockGhz), key: null),
          (label: 'Power', value: formatPower(pc?.cpu.powerW), key: null),
          (
            label: 'Busiest core',
            value: formatPercent(pc?.cpu.busiestCore),
            key: null,
          ),
        ]
      : [
          (
            label: 'VRAM',
            value: formatPart(pc?.gpu?.memoryUsedGb, pc?.gpu?.memoryTotalGb),
            key: null,
          ),
          (label: 'Clock', value: formatClock(pc?.gpu?.clockGhz), key: null),
          (label: 'Power', value: formatPower(pc?.gpu?.powerW), key: null),
        ];
}
