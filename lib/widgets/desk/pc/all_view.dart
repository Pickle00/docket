import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/pc/nested_rings.dart';
import 'package:docket/widgets/desk/pc/resource_row.dart';
import 'package:flutter/material.dart';

/// Everything at a glance.
class AllView extends StatelessWidget {
  const AllView({required this.history, super.key});

  final List<ReadingModel> history;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final pc = history.lastOrNull?.resources;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.margin,
        DeskSizes.ringsTop,
        DeskSizes.marginBesideDots,
        DeskSizes.ringsTop,
      ),
      child: Row(
        children: [
          NestedRings(pc: pc),
          const SizedBox(width: DeskSizes.columnGap),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: DeskSizes.listWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: DeskSizes.rowGap,
                  children: [
                    for (final resource in PcResource.values)
                      ResourceRow(resource: resource, history: history),
                    Divider(color: colors.track, height: DeskSizes.rowGap),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _speed(
                          colors,
                          DeskGlyph.down,
                          pc?.network.downMbitS,
                          'down',
                        ),
                        _speed(colors, DeskGlyph.up, pc?.network.upMbitS, 'up'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _speed(
    DeskColors colors,
    DeskGlyph glyph,
    double? value,
    String direction,
  ) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: DeskSizes.dotGap,
    children: [
      DeskIcon(glyph, size: DeskSizes.icon, color: colors.network),
      Text(
        formatNetworkSpeed(value),
        style: DeskTypography.title.copyWith(color: colors.text),
      ),
      Text(
        'Mb/s $direction',
        style: DeskTypography.body.copyWith(color: colors.secondary),
      ),
    ],
  );
}
