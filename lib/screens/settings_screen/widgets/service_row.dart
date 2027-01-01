import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';

/// Something to connect Docket to: what it is for until it is set up, and
/// after that how it is doing.
class ServiceRow extends StatelessWidget {
  const ServiceRow({
    required this.title,
    required this.detail,
    required this.onPressed,
    this.statusColor,
    super.key,
  });

  final String title;
  final String detail;

  /// Null until it is set up.
  final Color? statusColor;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = statusColor;
    return AppPanel(
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: text.titleMedium),
                if (color == null)
                  Text(detail, style: text.bodySmall)
                else
                  StatusLine(text: detail, color: color),
              ],
            ),
          ),
          FilledButton.tonal(
            onPressed: onPressed,
            child: Text(color == null ? 'Set up' : 'Manage'),
          ),
        ],
      ),
    );
  }
}
