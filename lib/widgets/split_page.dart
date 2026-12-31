import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A drawing on the left and what to do about it on the right. Stacks in a
/// narrow window, and scrolls when there is not enough height.
class SplitPage extends StatelessWidget {
  const SplitPage({required this.drawing, required this.children, super.key});

  final Widget drawing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = constraints.maxWidth < AppSizes.compactBreakpoint;
      final picture = ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.drawingWidth),
        child: drawing,
      );
      final content = ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.contentWidth),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.l,
          children: children,
        ),
      );
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - AppSpacing.xl * 2,
          ),
          child: Center(
            child: compact
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: AppSpacing.xl,
                    children: [picture, content],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: AppSpacing.xxl,
                    children: [
                      Flexible(child: picture),
                      Flexible(child: content),
                    ],
                  ),
          ),
        ),
      );
    },
  );
}
