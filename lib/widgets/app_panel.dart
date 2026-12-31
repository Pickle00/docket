import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// The rounded dark surface that groups related things.
class AppPanel extends StatelessWidget {
  const AppPanel({
    required this.child,
    this.radius = AppRadii.panel,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.m,
      vertical: AppSpacing.s,
    ),
    super.key,
  });

  final Widget child;
  final double radius;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Material(
    color: Theme.of(context).colorScheme.surfaceContainer,
    borderRadius: BorderRadius.circular(radius),
    clipBehavior: Clip.antiAlias,
    child: Padding(padding: padding, child: child),
  );
}
