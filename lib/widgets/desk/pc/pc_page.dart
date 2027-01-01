import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/pc/all_view.dart';
import 'package:docket/widgets/desk/pc/disk_view.dart';
import 'package:docket/widgets/desk/pc/memory_view.dart';
import 'package:docket/widgets/desk/pc/network_view.dart';
import 'package:docket/widgets/desk/pc/processor_view.dart';
import 'package:docket/widgets/desk/pc/top_apps_view.dart';
import 'package:flutter/material.dart';

/// All, Top apps, CPU, GPU, Memory, Disk, and Network, one above the other.
class PcPage extends StatelessWidget {
  const PcPage({required this.desk, super.key});

  final DeskModel desk;

  @override
  Widget build(BuildContext context) {
    final history = desk.history;
    final pc = history.lastOrNull?.resources;
    return DeskPager(
      panel: DeskPanel.pc,
      axis: Axis.vertical,
      dotsAlignment: Alignment.centerRight,
      dotsPadding: const EdgeInsets.only(right: DeskSizes.dotsRight),
      pages: [
        AllView(history: history),
        TopAppsView(
          apps: desk.apps,
          icons: desk.icons,
          memoryTotalGb: pc?.memory.totalGb,
        ),
        ProcessorView(resource: PcResource.cpu, history: history),
        ProcessorView(resource: PcResource.gpu, history: history),
        MemoryView(pc: pc),
        DiskView(pc: pc),
        NetworkView(history: history),
      ],
    );
  }
}
