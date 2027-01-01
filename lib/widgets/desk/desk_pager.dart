import 'package:docket/models/desk_place_model/desk_place_model.dart';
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
    this.page,
    this.show,
    this.dotless,
    this.dotsChange,
    super.key,
  });

  final List<Widget> pages;
  final Axis axis;
  final Alignment dotsAlignment;
  final EdgeInsets dotsPadding;

  /// Which set of pages these are, to come back to the one last shown.
  final DeskPanel? panel;

  /// Kept up to date with the page that is shown, for who wants to know.
  final ValueNotifier<int>? page;

  /// A page to turn to by itself, whenever it changes.
  final int? show;

  /// Whether a page has no room for the dots.
  final bool Function(int page)? dotless;

  /// Says when [dotless] may answer differently.
  final Listenable? dotsChange;

  @override
  State<DeskPager> createState() => _DeskPagerState();
}

class _DeskPagerState extends State<DeskPager> {
  late final PageController _controller;
  late final ValueNotifier<int> _page;

  /// The page that was left on, while there are not yet that many.
  int? _wanted;

  @override
  void initState() {
    super.initState();
    final panel = widget.panel;
    final saved =
        widget.show ??
        (panel == null
            ? 0
            : DeskPageMemory.maybeOf(context)?.pageOf(panel) ?? 0);
    final first = saved.clamp(0, widget.pages.length - 1);
    if (saved != first) _wanted = saved;
    _controller = PageController(initialPage: first);
    _page = widget.page ?? ValueNotifier(first);
    // Whoever listens cannot be told while this is still being built.
    if (_page.value != first) _afterFrame(() => _page.value = first);
  }

  @override
  void didUpdateWidget(DeskPager oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wanted = _wanted;
    final last = widget.pages.length - 1;
    if (widget.show case final show? when show != oldWidget.show) {
      _turnTo(show);
    } else if (wanted != null && wanted <= last) {
      _wanted = null;
      _turnTo(wanted);
    } else if (_page.value > last) {
      _turnTo(last);
    }
  }

  /// Once the pages are laid out, which is when they can be turned.
  void _turnTo(int page) => _afterFrame(() {
    if (!_controller.hasClients) return;
    final target = page.clamp(0, widget.pages.length - 1);
    _controller.jumpToPage(target);
    _page.value = target;
  });

  void _afterFrame(VoidCallback run) =>
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) run();
      });

  void _onPageChanged(int page) {
    // Somebody swiped, so the page that was left on is no longer waited for.
    _wanted = null;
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

  Widget _still(int index, Widget page) => ListenableBuilder(
    listenable: _controller,
    child: page,
    builder: (_, child) => _Resting(shown: _shows(index), page: child!),
  );

  @override
  void dispose() {
    _controller.dispose();
    if (widget.page == null) _page.dispose();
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
              child: ListenableBuilder(
                listenable: Listenable.merge([_page, widget.dotsChange]),
                builder: (_, _) => widget.dotless?.call(_page.value) ?? false
                    ? const SizedBox.shrink()
                    : PageDots(
                        count: widget.pages.length,
                        current: _page.value,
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

/// Rests a page that cannot be seen, which is kept alive: its animations and
/// timers stop, and news does not build it again until it comes back into view.
class _Resting extends StatefulWidget {
  const _Resting({required this.shown, required this.page});

  final bool shown;
  final Widget page;

  @override
  State<_Resting> createState() => _RestingState();
}

class _RestingState extends State<_Resting> {
  late Widget _page = widget.page;

  @override
  Widget build(BuildContext context) {
    // The same widget as before is not built again.
    if (widget.shown) _page = widget.page;
    return TickerMode(enabled: widget.shown, child: _page);
  }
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
