import 'dart:math';

import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/pc/load_graph.dart';
import 'package:flutter/material.dart';

/// Download and upload side by side.
class NetworkView extends StatelessWidget {
  const NetworkView({required this.history, super.key});

  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) {
    final network = history.lastOrNull?.resources.network;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.margin,
        DeskSizes.marginTop,
        DeskSizes.margin,
        DeskSizes.marginBottom,
      ),
      child: Row(
        spacing: DeskSizes.tileGap,
        children: [
          Expanded(
            child: _Direction(
              glyph: DeskGlyph.down,
              label: 'Download',
              value: network?.downMbitS,
              points: graphPoints(history, (pc) => pc.network.downMbitS),
            ),
          ),
          Expanded(
            child: _Direction(
              glyph: DeskGlyph.up,
              label: 'Upload',
              value: network?.upMbitS,
              points: graphPoints(history, (pc) => pc.network.upMbitS),
              note: _ping(network),
            ),
          ),
        ],
      ),
    );
  }

  String _ping(NetworkModel? network) => 'Ping ${formatPing(network?.pingMs)}';
}

class _Direction extends StatelessWidget {
  const _Direction({
    required this.glyph,
    required this.label,
    required this.value,
    required this.points,
    this.note,
  });

  final DeskGlyph glyph;
  final String label;
  final double? value;
  final List<GraphPoint> points;
  final String? note;

  /// A quiet line should not fill the graph.
  static const double _minCeiling = 1;
  static const double _headroom = 1.15;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final peak = peakOf(points);
    final secondary = DeskTypography.body.copyWith(color: colors.secondary);
    return Material(
      color: colors.panel,
      borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              DeskSizes.tilePadding,
              DeskSizes.tilePadding,
              DeskSizes.tilePadding,
              0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: DeskSizes.dotGap,
                  children: [
                    DeskIcon(
                      glyph,
                      size: DeskSizes.iconMedium,
                      color: colors.network,
                    ),
                    Expanded(
                      child: Text(
                        label,
                        style: DeskTypography.title.copyWith(
                          color: colors.text,
                        ),
                      ),
                    ),
                    if (note case final note?) Text(note, style: secondary),
                  ],
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formatNetworkSpeed(value),
                    style: DeskTypography.hero.copyWith(color: colors.text),
                  ),
                ),
                Text(
                  'Mb/s, peak ${formatNetworkSpeed(points.isEmpty ? null : peak)}',
                  style: secondary,
                ),
              ],
            ),
          ),
          const Spacer(),
          SizedBox(
            height: DeskSizes.networkGraphHeight,
            child: RepaintBoundary(
              child: LoadGraph(
                points: points,
                ceiling: max(_minCeiling, peak * _headroom),
                color: colors.network,
                filled: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
