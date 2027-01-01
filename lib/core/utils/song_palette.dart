import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:flutter/painting.dart';

/// Three tones of a cover's main color: a dark one to write on, a middle one
/// for the progress track, and a pale one for the less important text.
typedef SongPalette = ({Color surface, Color track, Color secondary});

SongPalette songPalette(CoverModel? cover, DeskColors colors) {
  if (cover == null || colors.night) {
    return (
      surface: colors.panel,
      track: colors.track,
      secondary: colors.secondary,
    );
  }
  final main = HSLColor.fromColor(Color(cover.color | 0xFF000000));
  final strength = main.saturation.clamp(0.0, 0.75);
  final surface = main
      .withSaturation(strength)
      .withLightness(main.lightness.clamp(0.17, 0.28));
  return (
    surface: surface.toColor(),
    track: surface
        .withSaturation(strength * 0.63)
        .withLightness(surface.lightness + 0.16)
        .toColor(),
    secondary: surface
        .withSaturation(strength * 0.9)
        .withLightness(0.82)
        .toColor(),
  );
}

/// Turns a picture into shades of one color, for the night theme.
ColorFilter nightFilter(DeskColors colors) {
  List<double> row(double channel) => [
    0.299 * channel,
    0.587 * channel,
    0.114 * channel,
    0,
    0,
  ];
  return ColorFilter.matrix([
    ...row(colors.text.r),
    ...row(colors.text.g),
    ...row(colors.text.b),
    0, 0, 0, 1, 0, //
  ]);
}
