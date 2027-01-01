import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/glide.dart';
import 'package:docket/widgets/desk/pc/detail_page.dart';
import 'package:flutter/material.dart';

/// The drives, how fast they are being used, and how warm they are.
class DiskView extends StatelessWidget {
  const DiskView({required this.pc, super.key});

  final ResourcesModel? pc;

  /// More drives than this would make the page too small to read.
  static const int _maxDrives = 3;

  @override
  Widget build(BuildContext context) {
    final disk = pc?.disk;
    return DetailPage(
      resource: PcResource.disk,
      pc: pc,
      corner: formatSize(disk == null ? null : diskTotalGb(disk)),
      children: [
        for (final drive
            in disk?.drives.take(_maxDrives) ?? const <DriveModel>[])
          _Drive(drive: drive),
        StatRow(
          stats: [
            (label: 'Read', value: formatDiskSpeed(disk?.readMbS), key: null),
            (label: 'Write', value: formatDiskSpeed(disk?.writeMbS), key: null),
            (label: 'Temperature', value: formatTemp(disk?.tempC), key: null),
          ],
        ),
      ],
    );
  }
}

class _Drive extends StatelessWidget {
  const _Drive({required this.drive});

  final DriveModel drive;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final share = drive.totalGb > 0 ? drive.usedGb / drive.totalGb : 0.0;
    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: DeskSizes.dotGap,
        children: [
          Row(
            spacing: DeskSizes.cardGap,
            children: [
              Expanded(
                child: Text(
                  drive.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: DeskTypography.body.copyWith(color: colors.text),
                ),
              ),
              Text(
                formatPart(drive.usedGb, drive.totalGb),
                style: DeskTypography.body.copyWith(color: colors.secondary),
              ),
            ],
          ),
          Glide(
            value: share.clamp(0.0, 1.0),
            builder: (_, filled, _) => LinearProgressIndicator(
              value: filled,
              minHeight: DeskSizes.driveBar,
              color: share > 0.9 ? colors.alert : colors.disk,
              backgroundColor: colors.track,
              borderRadius: BorderRadius.circular(AppRadii.pill),
              stopIndicatorColor: colors.track,
              trackGap: 0,
            ),
          ),
        ],
      ),
    );
  }
}
