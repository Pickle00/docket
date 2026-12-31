import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// Buttons side by side that wrap when there is no room.
class ActionRow extends StatelessWidget {
  const ActionRow({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Wrap(spacing: AppSpacing.s, runSpacing: AppSpacing.s, children: children);
}
