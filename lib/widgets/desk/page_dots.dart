import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:flutter/material.dart';

/// Shows which of several pages is open. The current one is a longer dash.
class PageDots extends StatelessWidget {
  const PageDots({
    required this.count,
    required this.current,
    this.axis = Axis.horizontal,
    super.key,
  });

  final int count;
  final int current;
  final Axis axis;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final flat = axis == Axis.horizontal;
    return Semantics(
      label: 'Page ${current + 1} of $count',
      child: Flex(
        direction: axis,
        mainAxisSize: MainAxisSize.min,
        spacing: DeskSizes.dotGap,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: AppMotion.short,
              width: flat && i == current
                  ? DeskSizes.dotCurrent
                  : DeskSizes.dot,
              height: !flat && i == current
                  ? DeskSizes.dotCurrent
                  : DeskSizes.dot,
              decoration: BoxDecoration(
                color: i == current
                    ? colors.text
                    : colors.secondary.withValues(alpha: DeskSizes.dotOpacity),
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
            ),
        ],
      ),
    );
  }
}
