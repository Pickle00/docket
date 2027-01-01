import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:flutter/material.dart';

/// A drawer from the right edge over a dimmed page. Tapping beside it, or the
/// phone's back button, closes it.
class SideDrawer extends StatelessWidget {
  const SideDrawer({
    required this.open,
    required this.closeLabel,
    required this.onClose,
    required this.builder,
    super.key,
  });

  final bool open;
  final String closeLabel;
  final VoidCallback onClose;

  /// Only asked while open.
  final WidgetBuilder builder;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppMotion.medium;
    // The back button closes the drawer before anything else.
    return PopScope(
      canPop: !open,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onClose();
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: duration,
            child: open ? _scrim(colors) : const SizedBox.shrink(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: AnimatedSwitcher(
              duration: duration,
              switchInCurve: AppMotion.enter,
              switchOutCurve: AppMotion.exit,
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween(
                  begin: const Offset(1, 0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
              child: open ? builder(context) : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  /// A screen reader no longer finds what is behind it.
  Widget _scrim(DeskColors colors) => BlockSemantics(
    child: Semantics(
      label: closeLabel,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onClose,
        child: SizedBox.expand(
          child: ColoredBox(
            color: colors.screen.withValues(alpha: DeskSizes.scrimOpacity),
          ),
        ),
      ),
    ),
  );
}
