import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/screens/obs_screen/widgets/scene_row.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// OBS's scenes in the order the phone has them.
class SceneList extends StatelessWidget {
  const SceneList({required this.state, super.key});

  final StreamSettingsSuccess state;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scenes = arrangeScenes(state.obs.scenes, state.settings.scenes);
    final shown = scenes.where((entry) => entry.pref.shown).toList();
    // The line falls under the last scene of the first screen.
    final lastOfFirst = shown.length > firstScenes
        ? shown[firstScenes - 1].pref.key
        : null;
    void send(StreamSettingsEvent event) =>
        context.read<StreamSettingsBloc>().add(event);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s,
      children: [
        Row(
          spacing: AppSpacing.s,
          children: [
            Expanded(child: Text('Scenes from OBS', style: text.titleMedium)),
            Text(
              '${shown.length} on your phone, $maxScenes at most',
              style: text.bodySmall,
            ),
            IconButton(
              tooltip: 'Refresh',
              onPressed: () => send(const StreamSettingsEvent.refreshed()),
              icon: const Icon(Icons.refresh_rounded, size: AppSizes.iconSmall),
            ),
          ],
        ),
        AppPanel(
          child: scenes.isEmpty
              ? Text('Open OBS to see your scenes.', style: text.bodySmall)
              : ReorderableListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  buildDefaultDragHandles: false,
                  itemCount: scenes.length,
                  // Flutter counts the new place with the dragged row still
                  // in the list.
                  onReorder: (from, to) => send(
                    StreamSettingsEvent.sceneMoved(
                      from: from,
                      to: to > from ? to - 1 : to,
                    ),
                  ),
                  itemBuilder: (context, index) => SceneRow(
                    key: ValueKey(scenes[index].pref.key),
                    entry: scenes[index],
                    index: index,
                    divided: scenes[index].pref.key == lastOfFirst,
                    full: shown.length >= maxScenes,
                  ),
                ),
        ),
      ],
    );
  }
}
