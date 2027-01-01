import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/widgets/docket_mark.dart';
import 'package:flutter/material.dart';

class AppLoadingIndicator extends StatelessWidget {
  /// For a part of a page that is still being read.
  const AppLoadingIndicator({super.key}) : _starting = false;

  /// For the app starting, right after the splash screen: the mark is the size
  /// and in the place that the splash left it.
  const AppLoadingIndicator.startup({super.key}) : _starting = true;

  final bool _starting;

  @override
  Widget build(BuildContext context) {
    if (!_starting) {
      return Center(
        child: Semantics(
          label: 'Loading',
          child: const DocketMark(width: AppSizes.markSmall),
        ),
      );
    }
    final theme = Theme.of(context);
    // Equal space above and below keeps the mark in the middle.
    return Column(
      children: [
        const Spacer(),
        const DocketMark(width: AppSizes.mark),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: AppSpacing.l),
            child: Align(
              alignment: Alignment.topCenter,
              // Only shows when starting takes long enough to wonder about.
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: AppMotion.slowStart,
                curve: AppMotion.slowStartCurve,
                builder: (_, opacity, child) => Opacity(
                  opacity: opacity,
                  alwaysIncludeSemantics: true,
                  child: child,
                ),
                child: Text(
                  'Starting Docket',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
