import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/home/pc_graph_tile.dart';
import 'package:flutter/material.dart';

/// Four tiles with their graphs: the first page of the PC's half of Home.
class PcOverview extends StatelessWidget {
  const PcOverview({required this.history, super.key});

  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) => Column(
    spacing: DeskSizes.graphTileGap,
    children: [
      for (final row in [
        [PcResource.cpu, PcResource.gpu],
        [PcResource.memory, PcResource.disk],
      ])
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: DeskSizes.graphTileGap,
            children: [
              for (final resource in row)
                Expanded(
                  child: PcGraphTile(resource: resource, history: history),
                ),
            ],
          ),
        ),
    ],
  );
}
