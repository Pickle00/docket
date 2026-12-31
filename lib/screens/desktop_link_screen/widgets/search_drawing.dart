import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:flutter/material.dart';

/// A phone with waves moving outward while the PC is searching.
class SearchDrawing extends StatefulWidget {
  const SearchDrawing({super.key});

  @override
  State<SearchDrawing> createState() => _SearchDrawingState();
}

class _SearchDrawingState extends State<SearchDrawing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.searchPulse,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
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
  Widget build(BuildContext context) => Semantics(
    label: 'Searching for phones',
    child: RepaintBoundary(
      child: AspectRatio(
        aspectRatio: 1.2,
        child: CustomPaint(
          painter: _WavesPainter(
            progress: _controller,
            phone: Theme.of(context).colorScheme.surfaceContainer,
            outline: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    ),
  );
}

class _WavesPainter extends CustomPainter {
  _WavesPainter({
    required this.progress,
    required this.phone,
    required this.outline,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color phone;
  final Color outline;

  static const int _waves = 3;
  static const double _phoneWidth = 0.42;
  static const double _cornerShare = 0.28;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final phoneSize = Size(
      size.width * _phoneWidth,
      size.width * _phoneWidth / AppSizes.phoneAspect,
    );
    final room = size.width * (1 - _phoneWidth) - AppSizes.outline;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = AppSizes.outline;

    RRect shape(double growth) {
      final width = phoneSize.width + growth;
      final height = phoneSize.height + growth;
      return RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: width, height: height),
        Radius.circular(height * _cornerShare + growth * 0.1),
      );
    }

    for (var i = 0; i < _waves; i++) {
      final distance = (i + progress.value) / _waves;
      canvas.drawRRect(
        shape(room * distance),
        stroke..color = AppColors.network.withValues(alpha: 1 - distance),
      );
    }
    canvas
      ..drawRRect(shape(0), Paint()..color = phone)
      ..drawRRect(shape(0), stroke..color = outline);
  }

  @override
  bool shouldRepaint(_WavesPainter old) =>
      old.phone != phone || old.outline != outline;
}
