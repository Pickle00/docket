import 'package:flutter/widgets.dart';

/// Builds [child] again only when [shows] changes, so that news about one thing
/// does not rebuild what shows another.
class RebuildOn extends StatefulWidget {
  const RebuildOn({required this.shows, required this.child, super.key});

  /// Everything of the news that [child] reads, in a record.
  final Object? shows;
  final Widget child;

  @override
  State<RebuildOn> createState() => _RebuildOnState();
}

class _RebuildOnState extends State<RebuildOn> {
  late Widget _child = widget.child;

  @override
  void didUpdateWidget(RebuildOn old) {
    super.didUpdateWidget(old);
    if (old.shows != widget.shows) _child = widget.child;
  }

  @override
  Widget build(BuildContext context) => _child;
}
