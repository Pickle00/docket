import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/screens/edit_scene_screen/widgets/scene_form.dart';
import 'package:docket/widgets/app_empty_state.dart';
import 'package:docket/widgets/app_loading_indicator.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The name, picture and color one scene has on the phone.
class EditSceneScreen extends StatelessWidget {
  const EditSceneScreen({required this.sceneKey, super.key});

  final String sceneKey;

  @override
  Widget build(BuildContext context) => SubPage(
    title: 'Edit scene',
    child: BlocBuilder<StreamSettingsBloc, StreamSettingsState>(
      builder: (context, state) {
        if (state is StreamSettingsError) {
          return AppEmptyState(
            icon: Icons.error_outline_rounded,
            message: state.error,
          );
        }
        if (state is! StreamSettingsSuccess) {
          return const AppLoadingIndicator();
        }
        final entry = arrangeScenes(
          state.obs.scenes,
          state.settings.scenes,
        ).where((entry) => entry.pref.key == sceneKey).firstOrNull;
        // The scenes arrive a moment after OBS is connected again.
        if (entry == null) return const AppLoadingIndicator();
        return SceneForm(entry: entry);
      },
    ),
  );
}
