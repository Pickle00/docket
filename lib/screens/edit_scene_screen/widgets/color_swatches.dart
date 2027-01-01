import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/scene_colors.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:flutter/material.dart';

/// The ready colors, and a last one to pick any other.
class ColorSwatches extends StatelessWidget {
  const ColorSwatches({
    required this.selected,
    required this.picking,
    required this.onSelected,
    required this.onCustom,
    super.key,
  });

  final int selected;
  final bool picking;
  final ValueChanged<int> onSelected;
  final VoidCallback onCustom;

  static const int _hueSteps = 6;

  @override
  Widget build(BuildContext context) {
    final custom =
        picking || SceneColors.presets.every((preset) => preset.$1 != selected);
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: [
        for (final (index, preset) in SceneColors.presets.indexed)
          _swatch(
            context,
            label: 'Colour ${index + 1}',
            chosen: !custom && preset.$1 == selected,
            gradient: LinearGradient(
              colors: [
                StreamColors.of(context).scene(preset.$1).start,
                StreamColors.of(context).scene(preset.$1).end,
              ],
            ),
            onTap: () => onSelected(preset.$1),
          ),
        _swatch(
          context,
          label: 'Your own colour',
          chosen: custom,
          gradient: SweepGradient(
            colors: [
              for (var step = 0; step <= _hueSteps; step++)
                HSVColor.fromAHSV(
                  1,
                  step * 360 / _hueSteps % 360,
                  1,
                  1,
                ).toColor(),
            ],
          ),
          onTap: onCustom,
          child: Icon(
            Icons.add_rounded,
            size: AppSizes.iconSmall,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _swatch(
    BuildContext context, {
    required String label,
    required bool chosen,
    required Gradient gradient,
    required VoidCallback onTap,
    Widget? child,
  }) => Semantics(
    button: true,
    selected: chosen,
    label: label,
    child: InkResponse(
      onTap: onTap,
      radius: AppSizes.swatch / 2,
      child: Container(
        width: AppSizes.swatch + AppSizes.swatchRing * 2,
        height: AppSizes.swatch + AppSizes.swatchRing * 2,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: chosen
              ? Border.all(
                  color: Theme.of(context).colorScheme.onSurface,
                  width: AppSizes.swatchRing,
                )
              : null,
        ),
        child: Container(
          width: AppSizes.swatch,
          height: AppSizes.swatch,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: gradient),
          child: child,
        ),
      ),
    ),
  );
}
