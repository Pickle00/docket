import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_pager.dart';
import 'package:docket/widgets/desk/stream/all_scenes_view.dart';
import 'package:docket/widgets/desk/stream/on_air.dart';
import 'package:docket/widgets/desk/stream/scenes_card.dart';
import 'package:docket/widgets/desk/stream/status_card.dart';
import 'package:docket/widgets/desk/stream/stream_message.dart';
import 'package:flutter/material.dart';

/// The OBS stream. Past four scenes, a swipe up shows all of them.
class StreamPage extends StatelessWidget {
  const StreamPage({
    required this.desk,
    required this.onMixer,
    required this.stack,
    super.key,
  });

  final DeskModel desk;
  final VoidCallback onMixer;

  /// Which of its two pages is shown.
  final ValueNotifier<int> stack;

  static const EdgeInsets _margins = EdgeInsets.fromLTRB(
    DeskSizes.margin,
    DeskSizes.marginTop,
    DeskSizes.margin,
    DeskSizes.marginBottom,
  );

  @override
  Widget build(BuildContext context) {
    final stream = desk.stream;
    if (stream == null) return const SizedBox.shrink();
    if (stream.phase != StreamPhase.ready) {
      return Padding(
        padding: _margins,
        child: StreamMessage(phase: stream.phase),
      );
    }
    final pc = desk.history.lastOrNull?.resources;
    final overview = Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: _margins,
          child: Row(
            spacing: DeskSizes.tileGap,
            children: [
              Expanded(
                child: StatusCard(stream: stream, pc: pc),
              ),
              Expanded(
                child: ScenesCard(stream: stream, onMixer: onMixer),
              ),
            ],
          ),
        ),
        if (stream.live && desk.connected) const OnAirBar(),
      ],
    );
    if (stream.scenes.length <= firstScenes) return overview;
    return DeskPager(
      panel: DeskPanel.stream,
      axis: Axis.vertical,
      page: stack,
      dotsAlignment: Alignment.centerRight,
      dotsPadding: const EdgeInsets.only(right: DeskSizes.stackDotsRight),
      pages: [
        overview,
        AllScenesView(stream: stream, pc: pc, onMixer: onMixer),
      ],
    );
  }
}
