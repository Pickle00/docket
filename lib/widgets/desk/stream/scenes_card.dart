import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/core/theme/desk_sizes.dart';
import 'package:docket/core/theme/desk_typography.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/widgets/desk/stream/scene_tile.dart';
import 'package:docket/widgets/desk/stream/source_button.dart';
import 'package:docket/widgets/desk/stream/stream_pills.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The first four scenes, and the buttons for sounds and cameras.
class ScenesCard extends StatelessWidget {
  const ScenesCard({required this.stream, required this.onMixer, super.key});

  final StreamModel stream;
  final VoidCallback onMixer;

  @override
  Widget build(BuildContext context) {
    final colors = DeskColors.of(context);
    final scenes = stream.scenes.take(firstScenes).toList();
    void send(StreamCommand command) => context.read<DeskBloc>().add(
      DeskEvent.streamCommanded(command: command),
    );
    return Material(
      color: colors.panel,
      borderRadius: BorderRadius.circular(DeskSizes.tileRadius),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          DeskSizes.streamInset,
          DeskSizes.mixerTop,
          DeskSizes.streamInset,
          DeskSizes.streamInset,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Scenes',
                  style: DeskTypography.caption.copyWith(
                    color: colors.secondary,
                  ),
                ),
                MixerButton(onPressed: onMixer),
              ],
            ),
            const SizedBox(height: DeskSizes.scenesTop),
            if (scenes.isEmpty)
              Text(
                'Switch scenes on in Docket on your PC.',
                style: DeskTypography.body.copyWith(color: colors.secondary),
              ),
            for (var row = 0; row < scenes.length; row += 2) ...[
              if (row > 0) const SizedBox(height: DeskSizes.sceneGap),
              SizedBox(
                height: DeskSizes.sceneHeight,
                child: Row(
                  spacing: DeskSizes.sceneGap,
                  children: [
                    for (var i = row; i < row + 2; i++)
                      Expanded(
                        child: i < scenes.length
                            ? SceneTile(
                                name: scenes[i].name,
                                icon: scenes[i].icon,
                                color: scenes[i].color,
                                active: scenes[i].active,
                                onTap: () =>
                                    send(StreamCommand.scene(scenes[i].id)),
                              )
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
            ],
            const Spacer(),
            if (stream.sources.isNotEmpty)
              SizedBox(
                height: DeskSizes.streamButton,
                child: Row(
                  spacing: DeskSizes.streamGap,
                  children: [
                    for (final source in stream.sources)
                      Expanded(
                        child: SourceButton(
                          source: source,
                          onTap: () => send(
                            StreamCommand.source(source.id, on: !source.on),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
