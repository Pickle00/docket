import 'dart:math';

/// Where a line sits while a given line is being sung. A line with no room to
/// be seen whole keeps its place but is not `shown`.
typedef LineSlot = ({double top, bool current, bool shown});

/// The line at `index` and the ones beside it, centred in `room`. The next line
/// is given room before the previous one. A previous line that is not shown
/// still has its place wholly above, so that it leaves without crossing.
Map<int, LineSlot> lyricSlots({
  required int index,
  required bool wantsPrevious,
  required double previousHeight,
  required double currentHeight,
  required double nextHeight,
  required double gap,
  required double room,
}) {
  final after = currentHeight + gap + nextHeight;
  final showNext = after <= room;
  final block = showNext ? after : currentHeight;
  final showPrevious = wantsPrevious && previousHeight + gap + block <= room;
  final above = showPrevious ? previousHeight + gap : 0.0;
  final top = max(0.0, (room - above - block) / 2) + above;
  return {
    index - 1: (
      top: top - previousHeight - gap,
      current: false,
      shown: showPrevious,
    ),
    index: (top: top, current: true, shown: true),
    index + 1: (
      top: top + currentHeight + gap,
      current: false,
      shown: showNext,
    ),
  };
}
