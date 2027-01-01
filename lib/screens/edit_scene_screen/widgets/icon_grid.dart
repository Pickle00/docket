import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

class IconGrid extends StatelessWidget {
  const IconGrid({
    required this.selected,
    required this.color,
    required this.onSelected,
    super.key,
  });

  final SceneIcon selected;

  /// The scene's color, which fills the chosen picture.
  final int color;
  final ValueChanged<SceneIcon> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: AppSpacing.s,
    runSpacing: AppSpacing.s,
    children: [for (final icon in SceneIcon.values) _tile(context, icon)],
  );

  Widget _tile(BuildContext context, SceneIcon icon) {
    final scheme = Theme.of(context).colorScheme;
    final chosen = icon == selected;
    final paint = StreamColors.of(context).scene(color);
    final radius = BorderRadius.circular(AppRadii.lg);
    return Semantics(
      button: true,
      selected: chosen,
      label: icon.name,
      child: Ink(
        width: AppSizes.iconTileWidth,
        height: AppSizes.iconTileHeight,
        decoration: BoxDecoration(
          borderRadius: radius,
          color: chosen ? null : scheme.surfaceContainer,
          gradient: chosen
              ? LinearGradient(colors: [paint.start, paint.end])
              : null,
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => onSelected(icon),
          child: Center(
            child: DeskIcon(
              DeskGlyph.values.byName(icon.name),
              size: AppSizes.icon,
              color: chosen ? paint.onFill : scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
