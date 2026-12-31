import 'dart:async';

import 'package:flutter/material.dart';

/// Rebuilds its child at the start of every minute, and not at all while the
/// window cannot be seen.
class EveryMinute extends StatefulWidget {
  const EveryMinute({required this.builder, super.key});

  final Widget Function(BuildContext context, DateTime now) builder;

  @override
  State<EveryMinute> createState() => _EveryMinuteState();
}

class _EveryMinuteState extends State<EveryMinute> {
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (TickerMode.valuesOf(context).enabled) _schedule();
  }

  void _schedule() {
    final now = DateTime.now();
    final wait = Duration(
      seconds: 59 - now.second,
      milliseconds: 1000 - now.millisecond,
    );
    _timer = Timer(wait, () {
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, DateTime.now());
}
