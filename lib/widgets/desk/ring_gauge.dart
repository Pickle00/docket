import 'dart:math';

import 'package:docket/widgets/desk/glide.dart';
import 'package:flutter/material.dart';

/// A ring that fills with the value, with the number in its middle.
class RingGauge extends StatelessWidget {
  const RingGauge({
    required this.percent,
    required this.color,
    required this.track,
    required this.size,
    required this.stroke,
    required this.text,
    required this.textStyle,
    super.key,
  });

  final double percent;
  final Color color;
  final Color track;
  final double size;
  final double stroke;
  final String text;
  final TextStyle textStyle;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: Glide(
      value: percent / 100,
      builder: (_, share, child) => CustomPaint(
        painter: RingPainter(
          share: share,
          color: color,
          track: track,
          stroke: stroke,
        ),
        child: child,
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(stroke),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(text, style: textStyle),
          ),
        ),
      ),
    ),
  );
}

/// An arc with round ends that starts at the top and runs clockwise.
class RingPainter extends CustomPainter {
  const RingPainter({
    required this.share,
    required this.color,
    required this.track,
    required this.stroke,
  });

  final double share;
  final Color color;
  final Color track;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(bounds, 0, 2 * pi, false, paint..color = track);
    if (share <= 0) return;
    final sweep = 2 * pi * share.clamp(0.0, 1.0);
    canvas.drawArc(bounds, -pi / 2, sweep, false, paint..color = color);
  }

  @override
  bool shouldRepaint(RingPainter old) =>
      old.share != share ||
      old.color != color ||
      old.track != track ||
      old.stroke != stroke;
}
