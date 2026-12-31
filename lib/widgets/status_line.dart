import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A colored dot with the words that explain it.
class StatusLine extends StatelessWidget {
  const StatusLine({required this.text, required this.color, super.key});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: AppSpacing.s,
    children: [
      Container(
        width: AppSizes.dot,
        height: AppSizes.dot,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      Flexible(
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    ],
  );
}
