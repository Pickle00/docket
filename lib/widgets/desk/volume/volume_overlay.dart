import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/app_model.dart';
import 'package:docket/models/volume_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/volume/volume_drawer.dart';
import 'package:flutter/material.dart';

/// The volume button in the corner of every page, and the drawer it opens.
/// Both are gone while [volume] is null.
class VolumeOverlay extends StatefulWidget {
  const VolumeOverlay({required this.volume, required this.icons, super.key});

  final VolumeModel? volume;

  /// By the number of the app.
  final Map<int, AppIconModel> icons;

  @override
  State<VolumeOverlay> createState() => _VolumeOverlayState();
}

class _VolumeOverlayState extends State<VolumeOverlay> {
  bool _open = false;

  @override
  void didUpdateWidget(VolumeOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    // It does not come back by itself after a lost connection.
    if (widget.volume == null) _open = false;
  }

  void _show({required bool open}) => setState(() => _open = open);

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final volume = widget.volume;
    final open = _open && volume != null;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : AppMotion.medium;
    // The phone's back button closes the drawer before anything else.
    return PopScope(
      canPop: !open,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _show(open: false);
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (volume != null)
            Positioned(
              right: DeskSizes.volumeButtonRight,
              bottom: DeskSizes.volumeButtonBottom,
              child: _button(colors),
            ),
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
              child: open
                  ? VolumeDrawer(
                      volume: volume,
                      icons: widget.icons,
                      onClose: () => _show(open: false),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }

  /// Dims the page and closes the drawer when tapped. A screen reader no
  /// longer finds what is behind it.
  Widget _scrim(DeskColors colors) => BlockSemantics(
    child: Semantics(
      label: 'Close volume',
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _show(open: false),
        child: SizedBox.expand(
          child: ColoredBox(
            color: colors.screen.withValues(alpha: DeskSizes.scrimOpacity),
          ),
        ),
      ),
    ),
  );

  Widget _button(DeskColors colors) => IconButton(
    tooltip: 'Volume',
    onPressed: () => _show(open: true),
    style: IconButton.styleFrom(
      fixedSize: const Size.square(DeskSizes.volumeButton),
      minimumSize: const Size.square(DeskSizes.volumeButton),
      padding: EdgeInsets.zero,
      backgroundColor: colors.panel,
      tapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
    ),
    icon: DeskIcon(
      DeskGlyph.volume,
      size: DeskSizes.volumeButtonIcon,
      color: colors.text,
    ),
  );
}
