import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/home/music_tile.dart';
import 'package:docket/widgets/desk/home/pc_network_tile.dart';
import 'package:docket/widgets/desk/home/pc_overview.dart';
import 'package:docket/widgets/desk/home/pc_single.dart';
import 'package:docket/widgets/desk/rebuild_on.dart';
import 'package:flutter/material.dart';

/// The song on the left and the PC on the right.
class HomePage extends StatelessWidget {
  const HomePage({required this.desk, super.key});

  final DeskModel desk;

  /// Where the Figma file puts the cards inside the PC's half.
  static const EdgeInsets _overview = EdgeInsets.fromLTRB(
    DeskSizes.graphCardPadding,
    DeskSizes.graphCardPadding,
    DeskSizes.graphCardPaddingDots,
    DeskSizes.graphCardPadding,
  );
  static const EdgeInsets _single = EdgeInsets.fromLTRB(
    DeskSizes.tilePadding,
    DeskSizes.tilePadding,
    DeskSizes.marginBesideDots - DeskSizes.dot,
    DeskSizes.tilePadding,
  );

  @override
  Widget build(BuildContext context) {
    final pc = desk.history.lastOrNull?.resources;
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
          // The PC's readings do not rebuild the song.
          Expanded(
            child: RebuildOn(
              shows: songParts(desk),
              child: MusicTile(desk: desk),
            ),
          ),
          Expanded(
            child: Material(
              color: DeskColors.of(context).panel,
              borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
              clipBehavior: Clip.antiAlias,
              child: DeskPager(
                panel: DeskPanel.home,
                axis: Axis.vertical,
                dotsAlignment: Alignment.centerRight,
                dotsPadding: const EdgeInsets.only(
                  right: DeskSizes.tileDotsRight,
                ),
                pages: [
                  Padding(
                    padding: _overview,
                    child: PcOverview(history: desk.history),
                  ),
                  for (final resource in PcResource.values)
                    Padding(
                      padding: _single,
                      child: PcSingle(resource: resource, pc: pc),
                    ),
                  Padding(
                    padding: _single,
                    child: PcNetworkTile(pc: pc),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
