import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// Download and upload in the PC's half of Home.
class PcNetworkTile extends StatelessWidget {
  const PcNetworkTile({required this.pc, super.key});

  final ResourcesModel? pc;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final secondary = DeskTypography.body.copyWith(color: colors.secondary);
    Widget speed(DeskGlyph glyph, String label, double? value) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          spacing: DeskSizes.dotGap,
          children: [
            DeskIcon(glyph, size: DeskSizes.iconMedium, color: colors.network),
            Text(
              label,
              style: DeskTypography.title.copyWith(color: colors.text),
            ),
          ],
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            spacing: DeskSizes.dotGap,
            children: [
              Text(
                formatNetworkSpeed(value),
                style: DeskTypography.value.copyWith(color: colors.text),
              ),
              Text('Mb/s', style: secondary),
            ],
          ),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        speed(DeskGlyph.down, 'Download', pc?.network.downMbitS),
        speed(DeskGlyph.up, 'Upload', pc?.network.upMbitS),
        Text('Ping ${formatPing(pc?.network.pingMs)}', style: secondary),
      ],
    );
  }
}
