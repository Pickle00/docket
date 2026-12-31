import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/date_utils.dart';
import 'package:docket/widgets/desk/every_minute.dart';
import 'package:flutter/material.dart';

/// The time, as large as it fits. [onSettings] adds a button in the corner.
class ClockPage extends StatelessWidget {
  const ClockPage({this.onSettings, super.key});

  final VoidCallback? onSettings;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            DeskSizes.margin,
            DeskSizes.clockTop,
            DeskSizes.margin,
            DeskSizes.marginBottom,
          ),
          child: EveryMinute(
            builder: (context, now) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  formatDay(now),
                  textAlign: TextAlign.center,
                  style: DeskTypography.large.copyWith(color: colors.secondary),
                ),
                Expanded(child: _time(colors, now)),
              ],
            ),
          ),
        ),
        if (onSettings case final onSettings?)
          Positioned(
            top: DeskSizes.marginTop,
            right: DeskSizes.marginTop,
            child: IconButton(
              tooltip: 'Display settings',
              onPressed: onSettings,
              style: IconButton.styleFrom(backgroundColor: colors.panel),
              icon: Icon(Icons.tune_rounded, color: colors.secondary),
            ),
          ),
      ],
    );
  }

  Widget _time(DeskColors colors, DateTime now) {
    final time = '${twoDigits(now.hour)}:${twoDigits(now.minute)}';
    return Semantics(
      label: time,
      excludeSemantics: true,
      child: FittedBox(
        child: Text.rich(
          TextSpan(
            style: DeskTypography.clock.copyWith(color: colors.text),
            children: [
              TextSpan(text: twoDigits(now.hour)),
              TextSpan(
                text: ':',
                style: TextStyle(color: colors.secondary),
              ),
              TextSpan(
                text: twoDigits(now.minute),
                style: TextStyle(color: colors.minutes),
              ),
            ],
          ),
          textScaler: TextScaler.noScaling,
        ),
      ),
    );
  }
}
