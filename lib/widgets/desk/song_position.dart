import 'dart:async';

import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/song_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Rebuilds its child as the song moves on: every frame for a moving bar, or
/// a few times a second when [every] is given. A paused song rebuilds nothing.
class SongPosition extends StatefulWidget {
  const SongPosition({
    required this.playback,
    required this.durationMs,
    required this.builder,
    this.every,
    super.key,
  });

  final PlaybackModel? playback;
  final int durationMs;
  final Duration? every;
  final Widget Function(BuildContext context, int positionMs) builder;

  @override
  State<SongPosition> createState() => _SongPositionState();
}

class _SongPositionState extends State<SongPosition>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker((_) => setState(() {}));
  Timer? _timer;
  bool _visible = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _visible = TickerMode.valuesOf(context).enabled;
    _follow();
  }

  @override
  void didUpdateWidget(SongPosition old) {
    super.didUpdateWidget(old);
    if (old.playback?.playing != widget.playback?.playing ||
        old.every != widget.every) {
      _follow();
    }
  }

  void _follow() {
    _timer?.cancel();
    _ticker.stop();
    // A hidden window must not be drawn, so the timer stops with the ticker.
    if (!_visible || !(widget.playback?.playing ?? false)) return;
    if (widget.every case final every?) {
      _timer = Timer.periodic(every, (_) => setState(() {}));
    } else {
      _ticker.start();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final playback = widget.playback;
    return widget.builder(
      context,
      playback == null
          ? 0
          : positionAt(playback, durationMs: widget.durationMs),
    );
  }
}
