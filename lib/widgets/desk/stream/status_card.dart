import 'dart:async';

import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/theme/stream_colors.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/desk_icon.dart';
import 'package:docket/widgets/desk/stream/hold_button.dart';
import 'package:docket/widgets/desk/stream/stream_button.dart';
import 'package:docket/widgets/desk/stream/stream_pills.dart';
import 'package:docket/widgets/desk/stream/stream_reading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// How the stream is doing, and the buttons to record, clip and go live.
class StatusCard extends StatefulWidget {
  const StatusCard({required this.stream, required this.pc, super.key});

  final StreamModel stream;
  final ResourcesModel? pc;

  @override
  State<StatusCard> createState() => _StatusCardState();
}

class _StatusCardState extends State<StatusCard> {
  Timer? _saved;

  @override
  void didUpdateWidget(StatusCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Said only once OBS really saved the clip.
    if (widget.stream.clipsSaved > oldWidget.stream.clipsSaved) {
      _saved?.cancel();
      _saved = Timer(AppMotion.toast, () => setState(() => _saved = null));
    }
  }

  @override
  void dispose() {
    _saved?.cancel();
    super.dispose();
  }

  void _send(StreamCommand command) =>
      context.read<DeskBloc>().add(DeskEvent.streamCommanded(command: command));

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final paint = StreamColors.of(context);
    final stream = widget.stream;
    final live = stream.live;
    final glow = live ? paint.glowLive : paint.glowReady;
    return ClipRRect(
      borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
      child: DecoratedBox(
        decoration: BoxDecoration(color: colors.panel),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topLeft,
              radius: DeskSizes.streamGlowReach,
              colors: [
                glow.withValues(alpha: DeskSizes.streamGlowOpacity),
                glow.withValues(alpha: 0),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  DeskSizes.streamPillInset,
                  DeskSizes.streamPillInset,
                  DeskSizes.streamPillInset,
                  0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    LivePill(live: live),
                    if (stream.recording)
                      RecordingPill(recordingMs: stream.recordingMs),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: DeskSizes.streamInset,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        live ? formatSongTime(stream.liveMs) : 'Ready',
                        style: DeskTypography.hero.copyWith(color: colors.text),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: DeskSizes.streamInset,
                ),
                child: Row(
                  children: [
                    for (final reading in [
                      StreamReading(
                        label: 'Dropped',
                        value: droppedText(stream),
                      ),
                      StreamReading(label: 'Mb/s', value: uploadText(stream)),
                      ...pcReadings(context, widget.pc),
                    ])
                      Expanded(child: reading),
                  ],
                ),
              ),
              const SizedBox(height: DeskSizes.streamButtonGapAbove),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  DeskSizes.streamInset,
                  0,
                  DeskSizes.streamInset,
                  DeskSizes.streamInset,
                ),
                child: Row(
                  spacing: DeskSizes.streamGap,
                  children: [
                    Expanded(child: _record(paint)),
                    Expanded(child: _clip(paint)),
                    Expanded(child: _goLive(paint)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _record(StreamColors paint) {
    final recording = widget.stream.recording;
    return StreamButton(
      label: recording ? 'Stop rec' : 'Record',
      glyph: recording ? DeskGlyph.stop : DeskGlyph.record,
      color: paint.record,
      iconColor: paint.recordIcon,
      solid: recording,
      onTap: () => _send(StreamCommand.recording(on: !recording)),
    );
  }

  Widget _clip(StreamColors paint) {
    final saved = _saved != null;
    return StreamButton(
      label: saved ? 'Saved' : 'Save clip',
      glyph: saved ? DeskGlyph.check : DeskGlyph.clip,
      color: paint.clip,
      iconColor: paint.clipIcon,
      solid: saved,
      // OBS can only save a clip while its replay buffer runs.
      onTap: widget.stream.clips
          ? () => _send(const StreamCommand.clip())
          : null,
    );
  }

  Widget _goLive(StreamColors paint) {
    final live = widget.stream.live;
    return HoldButton(
      label: live ? 'Hold to end' : 'Hold to start',
      color: live ? paint.record : paint.go,
      iconColor: live ? paint.recordIcon : paint.goIcon,
      onHeld: () => _send(StreamCommand.streaming(on: !live)),
    );
  }
}
