import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A group name with its settings beside it, or below it in a narrow window.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({required this.title, required this.child, super.key});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final heading = Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.m),
      child: Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.m),
      child: LayoutBuilder(
        builder: (context, constraints) =>
            constraints.maxWidth < AppSizes.compactBreakpoint
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [heading, child],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: AppSizes.settingsLabelWidth, child: heading),
                  Expanded(child: child),
                ],
              ),
      ),
    );
  }
}
