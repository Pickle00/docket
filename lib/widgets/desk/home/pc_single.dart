import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/ring_gauge.dart';
import 'package:flutter/material.dart';

typedef _Stat = ({String label, String value});

/// One resource filling the PC's half of Home.
class PcSingle extends StatelessWidget {
  const PcSingle({required this.resource, required this.pc, super.key});

  final PcResource resource;
  final ResourcesModel? pc;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final load = resourceLoad(resource, pc);
    final temp = resourceTemp(resource, pc);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            RingGauge(
              percent: load ?? 0,
              color: resourceColor(resource, colors),
              track: colors.track,
              size: DeskSizes.ringMedium,
              stroke: DeskSizes.ringMediumStroke,
              text: formatPercent(load),
              textStyle: DeskTypography.value.copyWith(color: colors.text),
            ),
            const SizedBox(width: DeskSizes.cardGap),
            Expanded(child: _headline(colors, temp)),
          ],
        ),
        const Spacer(),
        for (final stat in _stats) _StatLine(stat: stat),
      ],
    );
  }

  Widget _headline(DeskColors colors, double? temp) {
    final big = switch (resource) {
      PcResource.cpu || PcResource.gpu => formatTemp(temp),
      PcResource.memory || PcResource.disk => resourceDetail(resource, pc),
    };
    final small = switch (resource) {
      PcResource.cpu => formatClock(pc?.cpu.clockGhz),
      PcResource.gpu => 'Fan ${formatFan(pc?.gpu?.fanRpm)}',
      PcResource.memory => 'of ${formatSize(pc?.memory.totalGb)}',
      PcResource.disk =>
        pc == null ? missing : 'of ${formatSize(diskTotalGb(pc!.disk))}',
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: DeskSizes.dotGap,
          children: [
            DeskIcon(
              DeskGlyph.values.byName(resource.name),
              size: DeskSizes.iconMedium,
              color: colors.text,
            ),
            Flexible(
              child: Text(
                resource.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DeskTypography.title.copyWith(color: colors.text),
              ),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            big,
            style: DeskTypography.value.copyWith(
              color: isHot(temp) ? colors.alert : colors.text,
            ),
          ),
        ),
        Text(
          small,
          style: DeskTypography.body.copyWith(color: colors.secondary),
        ),
      ],
    );
  }

  List<_Stat> get _stats => switch (resource) {
    PcResource.cpu => [
      (label: 'Busiest core', value: formatPercent(pc?.cpu.busiestCore)),
      (label: 'Power', value: formatPower(pc?.cpu.powerW)),
    ],
    PcResource.gpu => [
      (
        label: 'VRAM',
        value: formatPart(pc?.gpu?.memoryUsedGb, pc?.gpu?.memoryTotalGb),
      ),
      (label: 'Clock', value: formatClock(pc?.gpu?.clockGhz)),
      (label: 'Power', value: formatPower(pc?.gpu?.powerW)),
    ],
    PcResource.memory => [
      for (final app in pc?.memory.apps ?? const <AppMemoryModel>[])
        (label: app.name, value: formatSize(app.usedGb)),
    ],
    PcResource.disk => [
      (label: 'Read', value: formatDiskSpeed(pc?.disk.readMbS)),
      (label: 'Write', value: formatDiskSpeed(pc?.disk.writeMbS)),
      (label: 'Temperature', value: formatTemp(pc?.disk.tempC)),
    ],
  };
}

class _StatLine extends StatelessWidget {
  const _StatLine({required this.stat});

  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: DeskSizes.dotGap),
      child: Row(
        spacing: DeskSizes.cardGap,
        children: [
          Expanded(
            child: Text(
              stat.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DeskTypography.body.copyWith(color: colors.secondary),
            ),
          ),
          Text(
            stat.value,
            style: DeskTypography.body.copyWith(color: colors.text),
          ),
        ],
      ),
    );
  }
}
