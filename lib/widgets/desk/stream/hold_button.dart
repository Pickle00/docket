import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/stream/stream_button.dart';
import 'package:flutter/material.dart';

/// Starts or ends the stream only when held, so that no stray touch can.
class HoldButton extends StatefulWidget {
  const HoldButton({
    required this.label,
    required this.color,
    required this.iconColor,
    required this.onHeld,
    super.key,
  });

  final String label;
  final Color color;
  final Color iconColor;
  final VoidCallback onHeld;

  @override
  State<HoldButton> createState() => _HoldButtonState();
}

class _HoldButtonState extends State<HoldButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _held =
      AnimationController(vsync: this, duration: AppMotion.hold)
        ..addStatusListener((status) {
          if (status != AnimationStatus.completed) return;
          _held.reset();
          widget.onHeld();
        });

  @override
  void didUpdateWidget(HoldButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    // It became the other button under the finger.
    if (widget.label != oldWidget.label) _held.reset();
  }

  @override
  void dispose() {
    _held.dispose();
    super.dispose();
  }

  void _letGo() => _held.reset();

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: widget.label,
    excludeSemantics: true,
    onLongPress: widget.onHeld,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _held.forward(from: 0),
      onTapUp: (_) => _letGo(),
      onTapCancel: _letGo,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DeskSizes.streamButtonRadius),
        child: ColoredBox(
          color: widget.color.withValues(alpha: DeskSizes.tintOpacity),
          child: AnimatedBuilder(
            animation: _held,
            builder: (context, _) {
              final holding = _held.value > 0;
              final onSolid = StreamColors.of(context).onSolid;
              return Stack(
                // The words get the button's width, to sit in its middle.
                fit: StackFit.passthrough,
                children: [
                  Positioned.fill(
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: _held.value,
                      child: ColoredBox(color: widget.color),
                    ),
                  ),
                  StreamButtonFace(
                    label: holding ? 'Keep holding' : widget.label,
                    glyph: DeskGlyph.broadcast,
                    iconColor: holding ? onSolid : widget.iconColor,
                    textColor: DeskColors.of(context).text,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
}
