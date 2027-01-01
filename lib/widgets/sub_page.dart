import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A page opened from the main one, with a way back.
class SubPage extends StatelessWidget {
  const SubPage({
    required this.title,
    required this.child,
    this.trailing,
    super.key,
  });

  final String title;
  final Widget child;

  /// Beside the title, or below it in a narrow window.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.pageWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.l,
              children: [
                LayoutBuilder(builder: _header),
                child,
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _header(BuildContext context, BoxConstraints constraints) {
    final narrow = constraints.maxWidth < AppSizes.compactBreakpoint;
    final row = Row(
      spacing: AppSpacing.m,
      children: [
        IconButton(
          tooltip: 'Back',
          onPressed: context.pop,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        if (!narrow) ?trailing,
      ],
    );
    if (!narrow || trailing == null) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      spacing: AppSpacing.s,
      children: [row, trailing!],
    );
  }
}
