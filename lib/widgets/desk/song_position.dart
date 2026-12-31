import 'dart:async';

import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/song_model.dart';
import 'package:flutter/material.dart';

/// Rebuilds its child as the song moves on, [every] so often. A paused song
/// rebuilds nothing.
class SongPosition extends StatefulWidget {
  const SongPosition({
    required this.playback,
    required this.durationMs,
    required this.builder,
    required this.every,
    super.key,
  });

  final PlaybackModel? playback;
  final int durationMs;
  final Duration every;
  final Widget Function(BuildContext context, int positionMs) builder;

  @override
  State<SongPosition> createState() => _SongPositionState();
}

class _SongPositionState extends State<SongPosition> {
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
    // A hidden page or window must not be redrawn.
    if (!_visible || !(widget.playback?.playing ?? false)) return;
    _timer = Timer.periodic(widget.every, (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer?.cancel();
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
