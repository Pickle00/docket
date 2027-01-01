import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/stream/scene_badge.dart';
import 'package:flutter/material.dart';

/// One scene. The live one is full of its color and glows.
class SceneTile extends StatelessWidget {
  const SceneTile({
    required this.name,
    required this.icon,
    required this.color,
    required this.active,
    this.large = false,
    this.onTap,
    super.key,
  });

  final String name;
  final SceneIcon icon;
  final int color;
  final bool active;

  /// The bigger type of the page with every scene.
  final bool large;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = StreamColors.of(context);
    final paint = colors.scene(color);
    final radius = BorderRadius.circular(
      large ? DeskSizes.sceneRadiusLarge : DeskSizes.sceneRadius,
    );
    final mark = large ? DeskSizes.sceneMarkLarge : DeskSizes.sceneMark;
    final words = (large ? DeskTypography.sceneLarge : DeskTypography.body)
        .copyWith(
          color: active
              ? paint.onFill
              : DeskColors.of(
                  context,
                ).text.withValues(alpha: DeskSizes.sceneNameOpacity),
        );
    Color tinted(Color base, double alpha) =>
        Color.alphaBlend(base.withValues(alpha: alpha), colors.tile);

    return Semantics(
      button: onTap != null,
      selected: active,
      label: name,
      excludeSemantics: true,
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.short,
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: active
                ? [paint.start, paint.end]
                : [
                    tinted(paint.start, DeskSizes.sceneTintStart),
                    tinted(paint.end, DeskSizes.sceneTintEnd),
                  ],
          ),
          boxShadow: [
            BoxShadow(
              color: paint.start.withValues(
                alpha: active ? DeskSizes.sceneGlowOpacity : 0,
              ),
              blurRadius: DeskSizes.sceneGlow,
              offset: const Offset(0, DeskSizes.sceneGlowDrop),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  right: -DeskSizes.sceneMarkOut,
                  bottom: -DeskSizes.sceneMarkOut,
                  child: Opacity(
                    opacity: active
                        ? DeskSizes.sceneMarkOpacityActive
                        : DeskSizes.sceneMarkOpacity,
                    child: DeskIcon(
                      DeskGlyph.values.byName(icon.name),
                      size: mark,
                      color: active ? paint.onFill : paint.mark,
                    ),
                  ),
                ),
                Positioned(
                  left: DeskSizes.sceneInset,
                  top: DeskSizes.sceneInset,
                  child: SceneBadge(
                    icon: icon,
                    color: color,
                    size: large
                        ? DeskSizes.sceneBadgeLarge
                        : DeskSizes.sceneBadge,
                    radius: large
                        ? DeskSizes.sceneBadgeRadiusLarge
                        : DeskSizes.sceneBadgeRadius,
                    inverted: active,
                  ),
                ),
                if (active)
                  Positioned(
                    right: DeskSizes.sceneInset,
                    top: DeskSizes.sceneInset,
                    child: CircleAvatar(
                      radius: DeskSizes.sceneCheck / 2,
                      backgroundColor: paint.onFill,
                      child: DeskIcon(
                        DeskGlyph.check,
                        size: DeskSizes.sceneCheckIcon,
                        color: paint.start,
                      ),
                    ),
                  ),
                Positioned(
                  left: DeskSizes.sceneNameLeft,
                  right: DeskSizes.sceneNameLeft,
                  bottom: DeskSizes.sceneNameBottom,
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: words,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
