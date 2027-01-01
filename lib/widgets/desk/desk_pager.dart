import 'package:docket/models/desk_place_model.dart';
import 'package:docket/widgets/desk/desk_page_memory.dart';
import 'package:docket/widgets/desk/page_dots.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// Pages to swipe through, with their dots at one edge.
class DeskPager extends StatefulWidget {
  const DeskPager({
    required this.pages,
    required this.dotsAlignment,
    required this.dotsPadding,
    this.axis = Axis.horizontal,
    this.panel,
    super.key,
  });

  final List<Widget> pages;
  final Axis axis;
  final Alignment dotsAlignment;
  final EdgeInsets dotsPadding;

  /// Which set of pages these are, to come back to the one last shown.
  final DeskPanel? panel;

  @override
  State<DeskPager> createState() => _DeskPagerState();
}

class _DeskPagerState extends State<DeskPager> {
  late final PageController _controller;
  late final ValueNotifier<int> _page;

  @override
  void initState() {
    super.initState();
    final panel = widget.panel;
    final saved = panel == null
        ? 0
        : DeskPageMemory.maybeOf(context)?.pageOf(panel) ?? 0;
    final first = saved.clamp(0, widget.pages.length - 1);
    _controller = PageController(initialPage: first);
    _page = ValueNotifier(first);
  }

  void _onPageChanged(int page) {
    _page.value = page;
    if (widget.panel case final panel?) {
      DeskPageMemory.maybeOf(context)?.onPage(panel, page);
    }
  }

  /// Whether any of the page at [index] is in view, as it is mid swipe.
  bool _shows(int index) {
    final scrolled =
        _controller.hasClients && _controller.position.hasContentDimensions;
    final place = scrolled ? _controller.page! : _page.value.toDouble();
    // A settled page can be a hair off a whole number.
    return (place - index).abs() < 0.999;
  }

  /// Stops the animations and timers of a page that cannot be seen, which
  /// would otherwise go on while it is kept alive.
  Widget _still(int index, Widget page) => ListenableBuilder(
    listenable: _controller,
    child: page,
    builder: (_, child) => TickerMode(enabled: _shows(index), child: child!),
  );

  @override
  void dispose() {
    _controller.dispose();
    _page.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      // A mouse can drag too, for the copy of the phone that runs on a PC.
      ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          scrollbars: false,
          dragDevices: PointerDeviceKind.values.toSet(),
        ),
        child: PageView(
          controller: _controller,
          scrollDirection: widget.axis,
          onPageChanged: _onPageChanged,
          children: [
            for (final (index, page) in widget.pages.indexed)
              _KeptAlive(child: _still(index, page)),
          ],
        ),
      ),
      Positioned.fill(
        child: IgnorePointer(
          child: Padding(
            padding: widget.dotsPadding,
            child: Align(
              alignment: widget.dotsAlignment,
              child: ValueListenableBuilder(
                valueListenable: _page,
                builder: (_, page, _) => PageDots(
                  count: widget.pages.length,
                  current: page,
                  axis: widget.axis,
                ),
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

/// Keeps an inner pager on its page while another outer page is shown.
class _KeptAlive extends StatefulWidget {
  const _KeptAlive({required this.child});

  final Widget child;

  @override
  State<_KeptAlive> createState() => _KeptAliveState();
}

class _KeptAliveState extends State<_KeptAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
