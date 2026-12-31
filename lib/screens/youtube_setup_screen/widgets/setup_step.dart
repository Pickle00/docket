import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:flutter/material.dart';

/// One numbered thing to do, with the button that helps with it beside it, or
/// below it in a narrow window.
class SetupStep extends StatelessWidget {
  const SetupStep({
    required this.number,
    required this.title,
    required this.text,
    this.action,
    super.key,
  });

  final int number;
  final String title;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppPanel(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final narrow = constraints.maxWidth < AppSizes.compactBreakpoint;
          return Row(
            spacing: AppSpacing.m,
            children: [
              CircleAvatar(
                radius: AppSizes.badge / 2,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                foregroundColor: theme.colorScheme.onSurface,
                child: Text('$number'),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    Text(text, style: theme.textTheme.bodySmall),
                    if (narrow && action != null)
                      Padding(
                        padding: const EdgeInsets.only(top: AppSpacing.s),
                        child: action,
                      ),
                  ],
                ),
              ),
              if (!narrow) ?action,
            ],
          );
        },
      ),
    );
  }
}
