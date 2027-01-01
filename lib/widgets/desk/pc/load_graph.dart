import 'dart:ui';

import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/resource_utils.dart';
import 'package:docket/widgets/desk/glide.dart';
import 'package:flutter/material.dart';

/// A line through the readings of the last minute, newest at the right edge.
class LoadGraph extends StatelessWidget {
  const LoadGraph({
    required this.points,
    required this.ceiling,
    required this.color,
    this.stroke = DeskSizes.lineStroke,
    this.filled = false,
    this.fading = false,
    this.marker = false,
    super.key,
  });

  final List<GraphPoint> points;

  /// The value at the top edge.
  final double ceiling;
  final Color color;
  final double stroke;
  final bool filled;

  /// The filled part fades out toward the bottom.
  final bool fading;

  /// A dot on the newest reading.
  final bool marker;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) return const SizedBox.expand();
    return Glide(
      value: ceiling,
      // The right edge moves on in time, so the line slides rather than jumps.
      builder: (_, top, _) => Glide(
        value: points.last.at.inMicroseconds.toDouble(),
        builder: (_, now, _) => CustomPaint(
          painter: _GraphPainter(this, now: now, ceiling: top),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _GraphPainter extends CustomPainter {
  const _GraphPainter(this.graph, {required this.now, required this.ceiling});

  final LoadGraph graph;

  /// The time at the right edge, in microseconds.
  final double now;
  final double ceiling;

  static const Duration _span = Duration(seconds: 60);
  static const double _markerRadius = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final points = graph.points;
    if (ceiling <= 0) return;
    final inset = graph.marker ? _markerRadius : graph.stroke / 2;
    final width = size.width - (graph.marker ? _markerRadius : 0);
    final height = size.height - inset * 2;
    final places = [
      for (final point in points)
        Offset(
          width -
              (now - point.at.inMicroseconds) / _span.inMicroseconds * width,
          inset + height * (1 - (point.value / ceiling).clamp(0.0, 1.0)),
        ),
    ];

    var previous = places.first;
    final line = Path()..moveTo(previous.dx, previous.dy);
    for (final next in places.skip(1)) {
      final middle = (previous.dx + next.dx) / 2;
      line.cubicTo(middle, previous.dy, middle, next.dy, next.dx, next.dy);
      previous = next;
    }
    // The newest reading comes in from beyond the right edge.
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, width, size.height));
    if (graph.filled) {
      final area = Path.from(line)
        ..lineTo(previous.dx, size.height)
        ..lineTo(places.first.dx, size.height)
        ..close();
      final fill = Paint()
        ..color = graph.color.withValues(alpha: DeskSizes.areaOpacity);
      if (graph.fading) {
        fill.shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            graph.color.withValues(alpha: DeskSizes.areaFadeOpacity),
            graph.color.withValues(alpha: 0),
          ],
        ).createShader(Offset.zero & size);
        // A shader takes its strength from the paint's own color.
        fill.color = graph.color;
      }
      canvas.drawPath(area, fill);
    }
    canvas.drawPath(
      line,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = graph.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = graph.color,
    );
    canvas.restore();
    if (graph.marker) {
      canvas.drawCircle(
        Offset(width, _heightAt(places, width)),
        _markerRadius,
        Paint()..color = graph.color,
      );
    }
  }

  /// How high the line is at [x], following its curve closely enough.
  double _heightAt(List<Offset> places, double x) {
    var from = places.first;
    for (final to in places) {
      if (to.dx >= x) {
        final span = to.dx - from.dx;
        final share = span > 0 ? (x - from.dx) / span : 1.0;
        return lerpDouble(from.dy, to.dy, share * share * (3 - 2 * share))!;
      }
      from = to;
    }
    return from.dy;
  }

  @override
  bool shouldRepaint(_GraphPainter old) =>
      old.graph.points != graph.points ||
      old.graph.color != graph.color ||
      old.now != now ||
      old.ceiling != ceiling;
}
