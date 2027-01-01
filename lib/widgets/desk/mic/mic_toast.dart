import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:flutter/material.dart';

/// Says over the whole screen that the microphone was just muted. A tap takes
/// it away.
class MicToast extends StatelessWidget {
  const MicToast({required this.onDismiss, super.key});

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Semantics(
      liveRegion: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onDismiss,
        child: ColoredBox(
          color: colors.screen.withValues(alpha: DeskSizes.micToastOpacity),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _disc(colors),
                  const SizedBox(height: DeskSizes.micToastGap),
                  Text(
                    'Mic muted',
                    style: DeskTypography.toast.copyWith(color: colors.text),
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    'Tap the mic button again to talk',
                    style: DeskTypography.body.copyWith(
                      color: colors.text.withValues(
                        alpha: DeskSizes.micHintOpacity,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// A filled circle with a faint ring of the same color around it.
  Widget _disc(DeskColors colors) => Container(
    width: DeskSizes.micHalo,
    height: DeskSizes.micHalo,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: colors.alert.withValues(alpha: DeskSizes.micHaloOpacity),
    ),
    child: Container(
      width: DeskSizes.micDisc,
      height: DeskSizes.micDisc,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: colors.alert),
      child: DeskIcon(
        DeskGlyph.micOff,
        size: DeskSizes.micToastIcon,
        color: colors.night ? colors.screen : colors.text,
      ),
    ),
  );
}
