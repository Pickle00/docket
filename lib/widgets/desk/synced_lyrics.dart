import 'dart:math';
import 'dart:ui';

import 'package:docket/core/utils/lyric_layout_utils.dart';
import 'package:docket/core/utils/lyrics_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/widgets/desk/lyric_line.dart';
import 'package:docket/widgets/desk/lyric_scroll.dart';
import 'package:docket/widgets/desk/song_position.dart';
import 'package:flutter/material.dart';

/// The line being sung, large, with the lines around it, scrolling as the song
/// goes on. Fills the room it is given. Lines come from [DeskModel.lyrics],
/// which must be synced.
class SyncedLyrics extends StatelessWidget {
  const SyncedLyrics({
    required this.desk,
    required this.currentStyle,
    required this.otherStyle,
    required this.gap,
    this.showPrevious = false,
    super.key,
  });

  final DeskModel desk;
  final TextStyle currentStyle;
  final TextStyle otherStyle;
  final double gap;
  final bool showPrevious;

  /// Shown during an introduction or a break.
  static const String _rest = '♪';

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final room = constraints.biggest;
      // One size for every line, small enough for the longest to fit, so that
      // the size does not differ from line to line.
      final longest = _height(context, '\n\n', currentStyle, room.width);
      final fit = min(1.0, room.height / longest);
      final current = currentStyle.apply(fontSizeFactor: fit);
      final other = otherStyle.apply(fontSizeFactor: fit);
      return SongPosition(
        playback: desk.playback,
        durationMs: desk.song?.durationMs ?? 0,
        wait: (position) =>
            timeToNextLine(desk.lyrics?.lines ?? const [], position),
        builder: (context, position) => LyricScroll(
          // Another song starts over, without scrolling.
          key: ValueKey(desk.song?.id),
          index: currentLine(desk.lyrics?.lines ?? const [], position),
          builder: (from, to, t) =>
              _draw(context, room, (current, other), from, to, t),
        ),
      );
    },
  );

  /// Every line travels from where it was to where it belongs now. Lines that
  /// were not there, or are not any more, fade as they move.
  Widget _draw(
    BuildContext context,
    Size room,
    (TextStyle, TextStyle) styles,
    int from,
    int to,
    double t,
  ) {
    final before = _slots(context, room, styles, from);
    final after = _slots(context, room, styles, to);
    final travel = switch ((before[to], after[to])) {
      (final old?, final new_?) => old.top - new_.top,
      // Too far to share a line, so everything leaves the room.
      _ => to > from ? room.height : -room.height,
    };
    final count = desk.lyrics?.lines.length ?? 0;
    return Stack(
      fit: StackFit.expand,
      children: [
        for (final line in {...before.keys, ...after.keys})
          if (line >= 0 && line < count || line == from || line == to)
            _line(
              line,
              before[line],
              after[line],
              travel,
              t,
              room.width,
              styles,
            ),
      ],
    );
  }

  Widget _line(
    int line,
    LineSlot? before,
    LineSlot? after,
    double travel,
    double t,
    double width,
    (TextStyle, TextStyle) styles,
  ) {
    final start = before?.top ?? after!.top + travel;
    final end = after?.top ?? before!.top - travel;
    final wasCurrent = before?.current ?? false;
    final isCurrent = after?.current ?? false;
    return Positioned(
      key: ValueKey(line),
      top: lerpDouble(start, end, t),
      left: 0,
      width: width,
      child: Opacity(
        opacity: lerpDouble(
          before?.shown ?? false ? 1 : 0,
          after?.shown ?? false ? 1 : 0,
          t,
        )!,
        child: LyricLine(
          text: _textAt(line, current: wasCurrent || isCurrent),
          emphasis: lerpDouble(wasCurrent ? 1 : 0, isCurrent ? 1 : 0, t)!,
          width: width,
          currentStyle: styles.$1,
          otherStyle: styles.$2,
        ),
      ),
    );
  }

  String _textAt(int index, {required bool current}) {
    final lines = desk.lyrics?.lines ?? const [];
    final text = index < 0 || index >= lines.length ? '' : lines[index].text;
    return text.isEmpty && current ? _rest : text;
  }

  Map<int, LineSlot> _slots(
    BuildContext context,
    Size room,
    (TextStyle, TextStyle) styles,
    int index,
  ) {
    final (current, other) = styles;
    final shrink = other.fontSize! / current.fontSize!;
    double height(int line, {bool sung = false}) =>
        _height(context, _textAt(line, current: sung), current, room.width) *
        (sung ? 1 : shrink);
    return lyricSlots(
      index: index,
      wantsPrevious: showPrevious,
      previousHeight: height(index - 1),
      currentHeight: height(index, sung: true),
      nextHeight: height(index + 1),
      gap: gap,
      room: room.height,
    );
  }

  double _height(
    BuildContext context,
    String text,
    TextStyle style,
    double width,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: DefaultTextStyle.of(context).style.merge(style),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: LyricLine.rows,
      ellipsis: '…',
    )..layout(maxWidth: width);
    final height = painter.height;
    painter.dispose();
    return height;
  }
}
