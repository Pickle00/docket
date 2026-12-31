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
    super.key,
  });

  final List<Widget> pages;
  final Axis axis;
  final Alignment dotsAlignment;
  final EdgeInsets dotsPadding;

  @override
  State<DeskPager> createState() => _DeskPagerState();
}

class _DeskPagerState extends State<DeskPager> {
  final PageController _controller = PageController();
  final ValueNotifier<int> _page = ValueNotifier(0);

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
          onPageChanged: (page) => _page.value = page,
          children: [for (final page in widget.pages) _KeptAlive(child: page)],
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
