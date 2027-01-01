import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/widgets/desk/glide.dart';
import 'package:docket/widgets/desk/pc/detail_page.dart';
import 'package:flutter/material.dart';

/// How memory is split, and which programs use the most.
class MemoryView extends StatelessWidget {
  const MemoryView({required this.pc, super.key});

  final ResourcesModel? pc;

  static const double _cachedOpacity = 0.45;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final memory = pc?.memory;
    final cached = colors.memory.withValues(alpha: _cachedOpacity);
    final body = DeskTypography.body;
    return DetailPage(
      resource: PcResource.memory,
      pc: pc,
      corner: formatSize(memory?.totalGb),
      children: [
        _SplitBar(memory: memory, cached: cached),
        StatRow(
          stats: [
            (
              label: 'Used',
              value: formatSize(memory?.usedGb),
              key: colors.memory,
            ),
            (label: 'Cached', value: formatSize(memory?.cachedGb), key: cached),
            (
              label: 'Free',
              value: formatSize(memory?.freeGb),
              key: colors.track,
            ),
          ],
        ),
        Column(
          spacing: DeskSizes.dotGap,
          children: [
            for (final app in memory?.apps ?? const <AppMemoryModel>[])
              Row(
                spacing: DeskSizes.cardGap,
                children: [
                  Expanded(
                    child: Text(
                      app.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body.copyWith(color: colors.text),
                    ),
                  ),
                  Text(
                    formatSize(app.usedGb),
                    style: body.copyWith(color: colors.secondary),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

/// The bar of memory in use, cached and free.
class _SplitBar extends StatelessWidget {
  const _SplitBar({required this.memory, required this.cached});

  final MemoryModel? memory;
  final Color cached;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: SizedBox(
          height: DeskSizes.splitBar,
          child: ColoredBox(
            color: colors.track,
            child: Glide(
              value: memory?.usedGb ?? 0,
              builder: (_, used, _) => Glide(
                value: memory?.cachedGb ?? 0,
                builder: (_, kept, _) => Glide(
                  value: memory?.freeGb ?? 0,
                  builder: (_, free, _) => Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _part(used, colors.memory),
                      _part(kept, cached),
                      _part(free, colors.track),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// A share of the bar, with a small gap after it.
  Widget _part(double gb, Color color) {
    final flex = (gb * 100).round();
    return flex <= 0
        ? const SizedBox.shrink()
        : Expanded(
            flex: flex,
            child: Padding(
              padding: const EdgeInsets.only(right: DeskSizes.splitGap),
              child: ColoredBox(color: color),
            ),
          );
  }
}
