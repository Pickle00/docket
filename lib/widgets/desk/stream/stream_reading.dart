import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:flutter/material.dart';

/// A small name above its number.
class StreamReading extends StatelessWidget {
  const StreamReading({
    required this.label,
    required this.value,
    this.color,
    super.key,
  });

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return MergeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: DeskTypography.caption.copyWith(color: colors.secondary),
          ),
          Text(
            value,
            style: DeskTypography.stat.copyWith(color: color ?? colors.text),
          ),
        ],
      ),
    );
  }
}

String droppedText(StreamModel stream) =>
    stream.dropped == null ? missing : '${stream.dropped!.toStringAsFixed(1)}%';

/// Megabits per second without the unit.
String uploadText(StreamModel stream) =>
    stream.kbps == null ? missing : (stream.kbps! / 1000).toStringAsFixed(1);

/// How hard the PC works while it streams.
List<StreamReading> pcReadings(
  BuildContext context,
  ResourcesModel? pc, {
  bool memory = false,
}) {
  final colors = DeskColors.of(context);
  return [
    for (final resource in [
      PcResource.cpu,
      PcResource.gpu,
      if (memory) PcResource.memory,
    ])
      StreamReading(
        label: resource == PcResource.memory ? 'RAM' : resource.label,
        value: formatPercent(resourceLoad(resource, pc)),
        color: resourceColor(resource, colors),
      ),
  ];
}
