import 'dart:ui';

import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/models/display_settings_model/display_settings_model.dart';

/// Whether the dim red theme is wanted at [now].
bool isNightAt(DisplaySettingsModel settings, DateTime now) {
  switch (settings.night) {
    case NightMode.off:
      return false;
    case NightMode.on:
      return true;
    case NightMode.scheduled:
      final minute = now.hour * 60 + now.minute;
      final from = settings.nightFrom;
      final to = settings.nightTo;
      // The night usually goes on past midnight.
      return from <= to
          ? minute >= from && minute < to
          : minute >= from || minute < to;
  }
}

/// Where the display sits at [now]. It moves a little every two minutes, so
/// that nothing lights the same pixels of an OLED screen for hours.
Offset pixelShiftAt(DateTime now) => const [
  Offset(-DeskSizes.shift, -DeskSizes.shift),
  Offset(DeskSizes.shift, -DeskSizes.shift),
  Offset(DeskSizes.shift, DeskSizes.shift),
  Offset(-DeskSizes.shift, DeskSizes.shift),
][(now.minute ~/ 2) % 4];
