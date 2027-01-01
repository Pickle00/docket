import 'dart:async';

import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:flutter/material.dart';

/// Rebuilds its child as the song moves on, each time [wait] says there is
/// something new to draw. A paused song rebuilds nothing.
class SongPosition extends StatefulWidget {
  const SongPosition({
    required this.playback,
    required this.durationMs,
    required this.builder,
    required this.wait,
    super.key,
  });

  final PlaybackModel? playback;
  final int durationMs;

  /// How long after a position in the song the child looks different, or null
  /// when it stays as it is.
  final Duration? Function(int positionMs) wait;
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
    // The position may have moved, or there may be other lines now.
    _follow();
  }

  int get _position => switch (widget.playback) {
    final playback? => positionAt(playback, durationMs: widget.durationMs),
    null => 0,
  };

  void _follow() {
    _timer?.cancel();
    // A hidden page or window must not be redrawn.
    if (!_visible || !(widget.playback?.playing ?? false)) return;
    final wait = widget.wait(_position);
    if (wait == null) return;
    _timer = Timer(wait < AppMotion.shortest ? AppMotion.shortest : wait, () {
      setState(() {});
      _follow();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _position);
}
