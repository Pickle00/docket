import 'package:docket/core/theme/app_motion.dart';
import 'package:flutter/material.dart';

/// Moves from one line of a song to another over a short time.
class LyricScroll extends StatefulWidget {
  const LyricScroll({required this.index, required this.builder, super.key});

  final int index;

  /// Draws the move from one index to another, `t` going from 0 to 1.
  final Widget Function(int from, int to, double t) builder;

  @override
  State<LyricScroll> createState() => _LyricScrollState();
}

class _LyricScrollState extends State<LyricScroll>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scroll = AnimationController(
    vsync: this,
    duration: AppMotion.long,
    value: 1,
  );
  late int _from = widget.index;

  @override
  void didUpdateWidget(LyricScroll old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    _from = old.index;
    if (MediaQuery.disableAnimationsOf(context)) {
      _scroll.value = 1;
    } else {
      _scroll.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRect(
    child: RepaintBoundary(
      child: AnimatedBuilder(
        animation: _scroll,
        builder: (context, _) => widget.builder(
          _scroll.isCompleted ? widget.index : _from,
          widget.index,
          AppMotion.standard.transform(_scroll.value),
        ),
      ),
    ),
  );
}
