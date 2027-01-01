import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:flutter/material.dart';

/// The Docket mark, at rest as the splash screen leaves it. Then the dot runs
/// laps of the loop, and the gap goes with it.
class DocketMark extends StatefulWidget {
  const DocketMark({required this.width, super.key});

  final double width;

  @override
  State<DocketMark> createState() => _DocketMarkState();
}

class _DocketMarkState extends State<DocketMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.lap,
  );
  late final Animation<double> _lap = _controller.drive(
    CurveTween(curve: AppMotion.lapCurve),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.reset();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(
      size: Size(
        widget.width,
        widget.width / _MarkPainter.bounds.size.aspectRatio,
      ),
      painter: _MarkPainter(_lap),
    ),
  );
}

/// Drawn on the same 1152 grid as the Android splash icon, so that the two
/// line up: android/app/src/main/res/drawable-v31/splash_animated.xml
class _MarkPainter extends CustomPainter {
  _MarkPainter(this.lap) : super(repaint: lap);

  final Animation<double> lap;

  static const bounds = Rect.fromLTRB(264, 320.5, 888, 830);
  static const double _stroke = 101;
  static const double _dot = 53.5;
  static const _corner = Radius.circular(186);

  /// The whole loop, clockwise from the straight end at the bottom.
  static final ui.PathMetric _loop =
      (Path()
            ..moveTo(650, 779.5)
            ..lineTo(500.5, 779.5)
            ..arcToPoint(const Offset(314.5, 593.5), radius: _corner)
            ..lineTo(314.5, 557)
            ..arcToPoint(const Offset(500.5, 371), radius: _corner)
            ..lineTo(651.5, 371)
            ..arcToPoint(const Offset(837.5, 557), radius: _corner)
            ..lineTo(837.5, 593.5)
            ..arcToPoint(const Offset(651.5, 779.5), radius: _corner)
            ..close())
          .computeMetrics()
          .single;

  /// The length of loop that the dot leaves open, with the dot half way along.
  static const double _gap = 186 * math.pi / 2 + 3;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / bounds.width)
      ..translate(-bounds.left, -bounds.top);

    final length = _loop.length;
    // At rest the dot is half a gap past where the drawn part ends.
    final home = length - _gap / 2;
    final dot = (home + lap.value * length) % length;
    final from = (dot + _gap / 2) % length;
    final to = from + length - _gap;

    final drawn = _loop.extractPath(from, math.min(to, length));
    if (to > length) {
      drawn.addPath(_loop.extractPath(0, to - length), Offset.zero);
    }

    canvas.drawPath(
      drawn,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _stroke
        ..strokeCap = StrokeCap.round
        ..shader = ui.Gradient.linear(
          const Offset(397, 397),
          const Offset(757, 757),
          AppColors.mark,
          const [0, 0.333, 0.667, 1],
        ),
    );
    canvas.drawCircle(
      _loop.getTangentForOffset(dot)!.position,
      _dot,
      Paint()..color = AppColors.text,
    );
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => oldDelegate.lap != lap;
}
