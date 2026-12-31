import 'package:docket/core/theme/app_motion.dart';
import 'package:flutter/material.dart';

/// Moves to each new reading at a steady pace over the time until the next one,
/// so that an indicator never jumps.
class Glide extends StatelessWidget {
  const Glide({
    required this.value,
    required this.builder,
    this.child,
    super.key,
  });

  final double value;

  /// Draws the indicator at where it has got to.
  final ValueWidgetBuilder<double> builder;
  final Widget? child;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: value),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppMotion.reading,
      builder: builder,
      child: child,
    ),
  );
}
