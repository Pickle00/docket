import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/stream/scene_tile.dart';
import 'package:docket/widgets/desk/stream/stream_pills.dart';
import 'package:docket/widgets/desk/stream/stream_reading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Every scene, four in a row, under one line about the stream.
class AllScenesView extends StatelessWidget {
  const AllScenesView({
    required this.stream,
    required this.pc,
    required this.onMixer,
    super.key,
  });

  final StreamModel stream;
  final ResourcesModel? pc;
  final VoidCallback onMixer;

  static const int _columns = 4;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final scenes = stream.scenes;
    // Two rows hold eight. More of them make a third row, each one shorter.
    final rows = scenes.length > _columns * 2 ? 3 : 2;
    return Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            DeskSizes.margin,
            DeskSizes.allScenesHeaderTop,
            DeskSizes.margin,
            DeskSizes.allScenesBottom,
          ),
          child: Column(
            spacing: DeskSizes.allScenesHeaderGap,
            children: [
              SizedBox(
                height: DeskSizes.allScenesHeader,
                child: Row(
                  children: [
                    LivePill(live: stream.live),
                    if (stream.live) ...[
                      const SizedBox(width: DeskSizes.allScenesTimeGap),
                      Text(
                        formatSongTime(stream.liveMs),
                        style: DeskTypography.stat.copyWith(color: colors.text),
                      ),
                    ],
                    const SizedBox(width: DeskSizes.allScenesTimeGap),
                    Expanded(child: _readings(context)),
                    const SizedBox(width: DeskSizes.allScenesMixerGap),
                    MixerButton(onPressed: onMixer),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  spacing: DeskSizes.sceneGap,
                  children: [
                    for (var row = 0; row < rows; row++)
                      Expanded(
                        child: Row(
                          spacing: DeskSizes.sceneGap,
                          children: [
                            for (var column = 0; column < _columns; column++)
                              Expanded(
                                child: _tile(context, row * _columns + column),
                              ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (stream.recording)
          Positioned(
            bottom: DeskSizes.recordingBottom,
            left: 0,
            right: 0,
            child: Center(
              child: RecordingPill(
                recordingMs: stream.recordingMs,
                height: DeskSizes.recordingHeight,
              ),
            ),
          ),
      ],
    );
  }

  Widget _readings(BuildContext context) => Align(
    alignment: Alignment.centerRight,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        spacing: DeskSizes.allScenesReadingGap,
        children: [
          StreamReading(
            label: 'Upload',
            value: stream.kbps == null
                ? uploadText(stream)
                : '${uploadText(stream)} Mb',
          ),
          StreamReading(label: 'Dropped', value: droppedText(stream)),
          ...pcReadings(context, pc, memory: true),
        ],
      ),
    ),
  );

  Widget _tile(BuildContext context, int index) {
    if (index >= stream.scenes.length) return const SizedBox.shrink();
    final scene = stream.scenes[index];
    return SceneTile(
      name: scene.name,
      icon: scene.icon,
      color: scene.color,
      active: scene.active,
      large: true,
      onTap: () => context.read<DeskBloc>().add(
        DeskEvent.streamCommanded(command: StreamCommand.scene(scene.id)),
      ),
    );
  }
}
