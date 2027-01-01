import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/color_utils.dart';
import 'package:docket/screens/edit_scene_screen/widgets/picker_track.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:flutter/material.dart';

/// Picks any color: its shade in the square, its hue on the bar, or typed in.
class ColorPickerPanel extends StatefulWidget {
  const ColorPickerPanel({
    required this.color,
    required this.onChanged,
    required this.onDone,
    super.key,
  });

  /// As 0xRRGGBB.
  final int color;
  final ValueChanged<int> onChanged;
  final VoidCallback onDone;

  @override
  State<ColorPickerPanel> createState() => _ColorPickerPanelState();
}

class _ColorPickerPanelState extends State<ColorPickerPanel> {
  // Kept as hue, saturation and value: black and grey have no hue of their
  // own, which would jump while dragging.
  late HSVColor _color = hsvOf(widget.color);
  late final TextEditingController _hex = TextEditingController(
    text: hexOf(widget.color),
  );

  static const int _hueSteps = 6;

  @override
  void dispose() {
    _hex.dispose();
    super.dispose();
  }

  void _pick(HSVColor color, {bool typed = false}) {
    setState(() => _color = color);
    final value = rgbOf(color);
    if (!typed) _hex.text = hexOf(value);
    widget.onChanged(value);
  }

  void _onTyped(String text) {
    if (parseHex(text) case final value?) _pick(hsvOf(value), typed: true);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Pure black and white: these are the ends of what can be picked.
    final white = const HSVColor.fromAHSV(1, 0, 0, 1).toColor();
    final black = const HSVColor.fromAHSV(1, 0, 0, 0).toColor();
    final pure = HSVColor.fromAHSV(1, _color.hue, 1, 1).toColor();
    return AppPanel(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        spacing: AppSpacing.m,
        children: [
          PickerTrack(
            label: 'Shade',
            height: AppSizes.pickerArea,
            radius: AppRadii.md,
            at: Offset(_color.saturation, 1 - _color.value),
            thumb: _color.toColor(),
            onMoved: (at) =>
                _pick(_color.withSaturation(at.dx).withValue(1 - at.dy)),
            layers: [
              LinearGradient(colors: [white, pure]),
              LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [black.withValues(alpha: 0), black],
              ),
            ],
          ),
          PickerTrack(
            label: 'Hue',
            height: AppSizes.hueBar,
            radius: AppRadii.pill,
            at: Offset(_color.hue / 360, 0.5),
            thumb: pure,
            // 360 is red again, which would move the thumb back to the start.
            onMoved: (at) => _pick(_color.withHue(at.dx * 359.9)),
            layers: [
              LinearGradient(
                colors: [
                  for (var step = 0; step <= _hueSteps; step++)
                    HSVColor.fromAHSV(
                      1,
                      step * 360 / _hueSteps % 360,
                      1,
                      1,
                    ).toColor(),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: AppSizes.hexField,
                child: TextField(
                  controller: _hex,
                  onChanged: _onTyped,
                  onSubmitted: (_) => widget.onDone(),
                  decoration: InputDecoration(
                    isDense: true,
                    fillColor: scheme.surfaceContainerHighest,
                    prefixIcon: Icon(
                      Icons.circle,
                      size: AppSizes.iconSmall,
                      color: _color.toColor(),
                      semanticLabel: 'Colour code',
                    ),
                  ),
                ),
              ),
              FilledButton(onPressed: widget.onDone, child: const Text('Done')),
            ],
          ),
        ],
      ),
    );
  }
}
