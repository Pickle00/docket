import 'dart:async';

import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:flutter/material.dart';

/// A volume level as a pill that is dragged sideways. The name and percent are
/// inside it, dark where the fill is behind them.
class VolumeBar extends StatefulWidget {
  const VolumeBar({
    required this.label,
    required this.level,
    required this.muted,
    required this.master,
    required this.onChanged,
    super.key,
  });

  final String label;

  /// From 0 to 100.
  final int level;
  final bool muted;
  final bool master;
  final ValueChanged<int> onChanged;

  @override
  State<VolumeBar> createState() => _VolumeBarState();
}

class _VolumeBarState extends State<VolumeBar> {
  /// How far a screen reader moves the level at a time.
  static const int _step = 5;

  /// Where the finger put the bar, until the PC reports the same.
  int? _held;
  Timer? _release;

  @override
  void didUpdateWidget(VolumeBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Muted since the drag, so the finger's level no longer applies.
    if (widget.muted && !oldWidget.muted) _letGo();
    final waiting = _release?.isActive ?? false;
    if (waiting && widget.level == _held && !widget.muted) _letGo();
  }

  @override
  void dispose() {
    _release?.cancel();
    super.dispose();
  }

  void _hold(int level) {
    final next = level.clamp(0, 100);
    _release?.cancel();
    if (next == _held) return;
    setState(() => _held = next);
    widget.onChanged(next);
  }

  void _wait() {
    _release?.cancel();
    _release = Timer(AppMotion.settle, () {
      if (mounted) setState(_letGo);
    });
  }

  void _letGo() {
    _release?.cancel();
    _held = null;
  }

  @override
  Widget build(BuildContext context) {
    final level = _held ?? widget.level;
    // Dragging a muted bar unmutes it, so it looks that way at once.
    final muted = widget.muted && _held == null;
    final still = _held != null || MediaQuery.disableAnimationsOf(context);
    return Semantics(
      slider: true,
      label: widget.label,
      value: muted ? 'Muted, $level%' : '$level%',
      increasedValue: '${(level + _step).clamp(0, 100)}%',
      decreasedValue: '${(level - _step).clamp(0, 100)}%',
      onIncrease: () => _nudge(level + _step),
      onDecrease: () => _nudge(level - _step),
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          void follow(Offset position) =>
              _hold((position.dx / constraints.maxWidth * 100).round());
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragStart: (drag) => follow(drag.localPosition),
            onHorizontalDragUpdate: (drag) => follow(drag.localPosition),
            onHorizontalDragEnd: (_) => _wait(),
            onHorizontalDragCancel: _wait,
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: level / 100),
              duration: still ? Duration.zero : AppMotion.short,
              builder: (context, portion, _) => _pill(context, portion, muted),
            ),
          );
        },
      ),
    );
  }

  void _nudge(int level) {
    _hold(level);
    _wait();
  }

  Widget _pill(BuildContext context, double portion, bool muted) {
    final colors = DeskColors.of(context);
    final fill = widget.master ? colors.text : colors.secondary;
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: ColoredBox(
        color: colors.track,
        child: SizedBox(
          height: DeskSizes.volumeBar,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (muted) ...[
                ClipRect(
                  clipper: _Portion(portion),
                  child: ColoredBox(
                    color: fill.withValues(alpha: DeskSizes.tintOpacity),
                  ),
                ),
                _words(colors.secondary),
              ] else ...[
                _words(colors.text),
                ClipRect(
                  clipper: _Portion(portion),
                  child: ColoredBox(color: fill, child: _words(colors.screen)),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _words(Color color) {
    final style = (widget.master ? DeskTypography.title : DeskTypography.body)
        .copyWith(color: color);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: DeskSizes.volumeBarPadding,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          ),
          Text(
            widget.muted && _held == null
                ? 'Muted'
                : '${_held ?? widget.level}%',
            style: style,
          ),
        ],
      ),
    );
  }
}

/// The left part of the bar, up to [portion] of its width.
class _Portion extends CustomClipper<Rect> {
  const _Portion(this.portion);

  final double portion;

  @override
  Rect getClip(Size size) =>
      Rect.fromLTWH(0, 0, size.width * portion, size.height);

  @override
  bool shouldReclip(_Portion oldClipper) => oldClipper.portion != portion;
}
