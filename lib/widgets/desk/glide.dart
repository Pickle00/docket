import 'dart:async';
import 'dart:ui';

import 'package:docket/core/theme/app_motion.dart';
import 'package:flutter/material.dart';

/// Moves to each new reading at a steady pace over the time until the next one,
/// so that an indicator never jumps. It moves in steps, because drawing every
/// frame would keep the screen busy all the time.
class Glide extends StatefulWidget {
  const Glide({
    required this.value,
    required this.builder,
    this.child,
    super.key,
  });

  final double value;

  /// Draws the indicator at where it has got to.
  final ValueWidgetBuilder<double> builder;
  final Widget? child;

  @override
  State<Glide> createState() => _GlideState();
}

class _GlideState extends State<Glide> {
  static final int _steps =
      AppMotion.reading.inMilliseconds ~/ AppMotion.glideStep.inMilliseconds;

  late double _shown = widget.value;
  late double _from = widget.value;
  int _step = 0;
  bool _moving = false;

  /// Hidden, or the phone asks for no animations.
  bool _still = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still =
        MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.valuesOf(context).enabled;
    if (_still) _arrive();
  }

  @override
  void didUpdateWidget(Glide old) {
    super.didUpdateWidget(old);
    if (old.value == widget.value) return;
    if (_still) return _arrive();
    _from = _shown;
    _step = 0;
    if (!_moving) _beat.addListener(_onBeat);
    _moving = true;
  }

  void _onBeat() => setState(() {
    if (++_step >= _steps) return _arrive();
    _shown = lerpDouble(_from, widget.value, _step / _steps)!;
  });

  void _arrive() {
    _stop();
    _shown = widget.value;
  }

  void _stop() {
    if (_moving) _beat.removeListener(_onBeat);
    _moving = false;
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      RepaintBoundary(child: widget.builder(context, _shown, widget.child));
}

final _Beat _beat = _Beat();

/// One beat for every indicator, so that they all change in the same frame.
/// With a timer each, some indicator would change in nearly every frame. It
/// only runs while one of them is moving.
class _Beat extends ChangeNotifier {
  Timer? _timer;

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _timer ??= Timer.periodic(AppMotion.glideStep, (_) => notifyListeners());
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (hasListeners) return;
    _timer?.cancel();
    _timer = null;
  }
}
