import 'dart:math';

import 'package:docket/core/theme/desk_sizes.dart';
import 'package:flutter/material.dart';

/// Scales the design to the screen. A screen of another shape gets more room
/// in one direction, never a stretched picture.
class DeskCanvas extends StatelessWidget {
  const DeskCanvas({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = min(
        constraints.maxWidth / DeskSizes.width,
        constraints.maxHeight / DeskSizes.height,
      );
      final size = constraints.biggest / scale;
      return FittedBox(
        child: SizedBox.fromSize(
          size: size,
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: DeskSizes.maxTextScale,
            child: child,
          ),
        ),
      );
    },
  );
}
