import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A colored surface with a ring that is dragged over it. [at] runs from 0 to
/// 1 across and down.
class PickerTrack extends StatelessWidget {
  const PickerTrack({
    required this.label,
    required this.height,
    required this.radius,
    required this.at,
    required this.thumb,
    required this.layers,
    required this.onMoved,
    super.key,
  });

  final String label;
  final double height;
  final double radius;
  final Offset at;
  final Color thumb;
  final List<Gradient> layers;
  final ValueChanged<Offset> onMoved;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, height);
        void move(Offset position) => onMoved(
          Offset(
            (position.dx / size.width).clamp(0, 1),
            (position.dy / size.height).clamp(0, 1),
          ),
        );
        return GestureDetector(
          onPanDown: (details) => move(details.localPosition),
          onPanUpdate: (details) => move(details.localPosition),
          child: SizedBox.fromSize(
            size: size,
            child: Stack(
              clipBehavior: Clip.none,
              fit: StackFit.expand,
              children: [
                for (final gradient in layers)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: gradient,
                      borderRadius: BorderRadius.circular(radius),
                    ),
                  ),
                Positioned(
                  left: at.dx * size.width - AppSizes.pickerThumb / 2,
                  top: at.dy * size.height - AppSizes.pickerThumb / 2,
                  width: AppSizes.pickerThumb,
                  height: AppSizes.pickerThumb,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: thumb,
                      border: Border.all(
                        color: Theme.of(context).colorScheme.onSurface,
                        width: AppSizes.swatchRing,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
