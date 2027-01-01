import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/app_usage_utils.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/widgets/desk/app_icon.dart';
import 'package:flutter/material.dart';

/// The app that uses the most, large, in the color of its icon.
class BusiestAppCard extends StatelessWidget {
  const BusiestAppCard({
    required this.app,
    required this.icon,
    required this.sort,
    required this.memoryTotalGb,
    super.key,
  });

  final AppUsageModel? app;
  final AppIconModel? icon;
  final AppSort sort;
  final double? memoryTotalGb;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final app = this.app;
    final tint = appTint(icon, colors, colors.cpu);
    return MergeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color.alphaBlend(
                  tint.withValues(alpha: DeskSizes.appHeroTint),
                  colors.panel,
                ),
                colors.panel,
              ],
              stops: const [0, DeskSizes.appHeroTintEnd],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [_glow(tint), if (app != null) _details(colors, app)],
          ),
        ),
      ),
    );
  }

  /// A soft light behind the icon.
  Widget _glow(Color tint) => Positioned(
    left: -DeskSizes.appHeroGlowOut,
    top: -DeskSizes.appHeroGlowOut,
    width: DeskSizes.appHeroGlow,
    height: DeskSizes.appHeroGlow,
    child: DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          colors: [
            tint.withValues(alpha: DeskSizes.appHeroGlowOpacity),
            tint.withValues(alpha: 0),
          ],
        ),
      ),
    ),
  );

  Widget _details(DeskColors colors, AppUsageModel app) {
    final percent = formatPercent(appPercent(app, sort, memoryTotalGb));
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        DeskSizes.appHeroPadding,
        DeskSizes.appHeroPaddingTop,
        DeskSizes.appHeroPadding,
        DeskSizes.tilePadding / 2,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: DeskSizes.appCardWidth - DeskSizes.appHeroPadding * 2,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIcon(icon: icon, size: DeskSizes.appHeroIcon),
              const SizedBox(height: DeskSizes.appHeroPadding),
              Text(
                'Using the most',
                style: DeskTypography.caption.copyWith(color: colors.secondary),
              ),
              Text(
                app.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: DeskTypography.appName.copyWith(color: colors.text),
              ),
              Text(
                '${formatAppMemory(app.memoryGb)} of memory',
                style: DeskTypography.caption.copyWith(color: colors.secondary),
              ),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  spacing: DeskSizes.dotGap,
                  children: [
                    Text(
                      percent,
                      style: DeskTypography.appPercent.copyWith(
                        color: colors.text,
                      ),
                    ),
                    Text(
                      sort.label,
                      style: DeskTypography.body.copyWith(
                        color: colors.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
