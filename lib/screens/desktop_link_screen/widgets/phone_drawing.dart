import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A phone lying on its side, with something on its screen.
class PhoneDrawing extends StatelessWidget {
  const PhoneDrawing({required this.child, this.active = true, super.key});

  final Widget child;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: AppSizes.phoneAspect,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppRadii.widget),
          border: Border.all(
            color: active ? colors.onSurface : colors.outlineVariant,
            width: AppSizes.outline,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Center(
            child: FittedBox(fit: BoxFit.scaleDown, child: child),
          ),
        ),
      ),
    );
  }
}
