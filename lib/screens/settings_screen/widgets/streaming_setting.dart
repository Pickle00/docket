import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/screens/settings_screen/widgets/service_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StreamingSetting extends StatelessWidget {
  const StreamingSetting({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<StreamSettingsBloc, StreamSettingsState>(
        builder: (context, state) {
          final set =
              state is StreamSettingsSuccess && state.settings.password != null;
          return ServiceRow(
            title: 'OBS',
            detail: switch (state) {
              StreamSettingsError(:final error) => error,
              StreamSettingsSuccess(:final obs, :final settings) when set =>
                obsStatus(obs, settings),
              _ => 'Control your stream from your phone',
            },
            statusColor: state is StreamSettingsSuccess && set
                ? _color(state.obs.phase)
                : null,
            onPressed: () => context.push(AppRoutes.obs),
          );
        },
      );

  Color _color(ObsPhase phase) => switch (phase) {
    ObsPhase.ready => AppColors.ok,
    ObsPhase.refused => AppColors.alert,
    ObsPhase.off || ObsPhase.closed => AppColors.textSecondary,
  };
}
