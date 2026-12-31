import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A page's heading with one short explanation.
class PageIntro extends StatelessWidget {
  const PageIntro({required this.title, this.text, super.key});

  final String title;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: theme.textTheme.headlineMedium),
        ),
        if (text case final text?)
          Text(
            text,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }
}
