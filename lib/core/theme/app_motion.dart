import 'package:flutter/animation.dart';

abstract final class AppMotion {
  static const Duration short = Duration(milliseconds: 150);
  static const Duration medium = Duration(milliseconds: 250);
  static const Duration long = Duration(milliseconds: 400);

  /// The time between readings of the PC, so that an indicator is still moving
  /// when the next one arrives.
  static const Duration reading = Duration(seconds: 1);

  /// How often a moving indicator is redrawn: fifteen times a second. A graph
  /// slides about a pixel in that time.
  static const Duration glideStep = Duration(milliseconds: 66);

  /// The least time between two redraws that follow a song, so that a song
  /// which stands at its end cannot redraw without a pause.
  static const Duration shortest = Duration(milliseconds: 50);

  /// How often a song's progress is redrawn. The bar moves so slowly that
  /// drawing it on every frame shows no difference.
  static const Duration progressStep = Duration(milliseconds: 250);

  /// How long a bar stays where it was dragged to while the PC catches up.
  static const Duration settle = Duration(milliseconds: 1500);

  /// How long a message over the whole screen stays.
  static const Duration toast = Duration(milliseconds: 1800);

  /// How long the button that starts or ends the stream is held.
  static const Duration hold = Duration(milliseconds: 1200);

  /// One outward pulse of the search drawing.
  static const Duration searchPulse = Duration(milliseconds: 2400);

  /// One lap of the loading mark's dot, with the rest before it.
  static const Duration lap = Duration(milliseconds: 1600);

  /// How long starting can take before it is put into words.
  static const Duration slowStart = Duration(milliseconds: 1500);

  static const Curve standard = Curves.easeInOutCubic;
  static const Curve lapCurve = Interval(0.15, 1, curve: standard);
  static const Curve slowStartCurve = Interval(0.7, 1);
  static const Curve enter = Curves.easeOut;
  static const Curve exit = Curves.easeIn;
}
