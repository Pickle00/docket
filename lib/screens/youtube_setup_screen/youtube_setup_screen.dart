import 'package:docket/blocs/youtube_setup_bloc/youtube_setup_bloc.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/extension_link_model/extension_link_model.dart';
import 'package:docket/screens/youtube_setup_screen/widgets/setup_step.dart';
import 'package:docket/screens/youtube_setup_screen/widgets/youtube_connected_view.dart';
import 'package:docket/widgets/app_error_view.dart';
import 'package:docket/widgets/app_loading_indicator.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class YoutubeSetupScreen extends StatelessWidget {
  const YoutubeSetupScreen({super.key});

  void _send(BuildContext context, YoutubeSetupEvent event) =>
      context.read<YoutubeSetupBloc>().add(event);

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<YoutubeSetupBloc, YoutubeSetupState>(
        builder: (context, state) {
          if (state is YoutubeSetupSuccess &&
              state.link == ExtensionLink.linked) {
            return SubPage(
              title: 'YouTube Music',
              trailing: const YoutubeStatus(),
              child: YoutubeConnectedView(state: state),
            );
          }
          return SubPage(
            title: 'Set up YouTube Music',
            child: _setup(context, state),
          );
        },
      );

  Widget _setup(BuildContext context, YoutubeSetupState state) {
    if (state is YoutubeSetupError) {
      return AppErrorView(
        message: state.error,
        onRetry: () => _send(context, const YoutubeSetupEvent.started()),
      );
    }
    if (state is! YoutubeSetupSuccess) return const AppLoadingIndicator();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        SetupStep(
          number: 1,
          title: 'Add the extension to your browser',
          text:
              'In Chrome or Edge, open the Extensions page, turn on '
              'Developer mode, choose Load unpacked, and pick this folder. '
              'It only reads music.youtube.com. Normal YouTube videos are '
              'ignored.',
          action: FilledButton.tonal(
            onPressed: () =>
                _send(context, const YoutubeSetupEvent.folderOpened()),
            child: const Text('Show folder'),
          ),
        ),
        SetupStep(
          number: 2,
          title: 'Copy your key',
          text: 'The key lets only your extension talk to Docket.',
          action: FilledButton(
            onPressed: () =>
                _send(context, const YoutubeSetupEvent.keyCopied()),
            child: Text(state.copied ? 'Copied' : 'Copy key'),
          ),
        ),
        const SetupStep(
          number: 3,
          title: 'Paste it in the extension',
          text:
              'Click the Docket icon in the browser toolbar (under the '
              'puzzle piece), paste, and press Save key. The line below '
              'changes when the link works.',
        ),
        if (state.problem case final problem?)
          StatusLine(text: problem, color: AppColors.alert),
        _status(state.link),
      ],
    );
  }

  Widget _status(ExtensionLink link) => switch (link) {
    ExtensionLink.linked => const StatusLine(
      text: 'Linked to the extension',
      color: AppColors.ok,
    ),
    ExtensionLink.failed => const StatusLine(
      text: 'Docket could not listen. Another program may use port 47801.',
      color: AppColors.alert,
    ),
    ExtensionLink.off || ExtensionLink.waiting => const StatusLine(
      text: 'Waiting for the extension',
      color: AppColors.waiting,
    ),
  };
}
