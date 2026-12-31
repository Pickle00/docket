import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:flutter/material.dart';

/// A phone or PC in a list, with what can be done about it.
class DeviceRow extends StatelessWidget {
  const DeviceRow({
    required this.icon,
    required this.name,
    required this.detail,
    required this.actions,
    this.detailColor,
    super.key,
  });

  final IconData icon;
  final String name;
  final String detail;
  final Color? detailColor;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final description = Row(
      spacing: AppSpacing.m,
      children: [
        Icon(icon, size: AppSizes.icon),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium,
              ),
              Text(
                detail,
                style: theme.textTheme.bodySmall?.copyWith(color: detailColor),
              ),
            ],
          ),
        ),
      ],
    );
    final buttons = Wrap(spacing: AppSpacing.s, children: actions);
    return AppPanel(
      child: LayoutBuilder(
        builder: (context, constraints) =>
            actions.length > 1 && constraints.maxWidth < AppSizes.contentWidth
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.s,
                children: [description, buttons],
              )
            : Row(
                spacing: AppSpacing.m,
                children: [
                  Expanded(child: description),
                  buttons,
                ],
              ),
      ),
    );
  }
}
