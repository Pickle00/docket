import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/screens/obs_screen/widgets/obs_setup_view.dart';
import 'package:docket/screens/obs_screen/widgets/streaming_view.dart';
import 'package:docket/widgets/app_error_view.dart';
import 'package:docket/widgets/app_loading_indicator.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Asks for the OBS password, and once it works, shows what the phone gets.
class ObsScreen extends StatelessWidget {
  const ObsScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<StreamSettingsBloc, StreamSettingsState>(
        builder: (context, state) {
          if (state is StreamSettingsError) {
            return SubPage(
              title: 'Streaming',
              child: AppErrorView(
                message: state.error,
                onRetry: () => context.read<StreamSettingsBloc>().add(
                  const StreamSettingsEvent.started(),
                ),
              ),
            );
          }
          if (state is! StreamSettingsSuccess) {
            return const SubPage(
              title: 'Streaming',
              child: AppLoadingIndicator(),
            );
          }
          if (needsObsSetup(state.obs, state.settings)) {
            return SubPage(
              title: 'Set up OBS',
              child: ObsSetupView(state: state),
            );
          }
          return SubPage(
            title: 'Streaming',
            trailing: StreamingStatus(state: state),
            child: StreamingView(state: state),
          );
        },
      );
}
