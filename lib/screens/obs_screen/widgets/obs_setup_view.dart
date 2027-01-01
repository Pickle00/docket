import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/screens/youtube_setup_screen/widgets/setup_step.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ObsSetupView extends StatefulWidget {
  const ObsSetupView({required this.state, super.key});

  final StreamSettingsSuccess state;

  @override
  State<ObsSetupView> createState() => _ObsSetupViewState();
}

class _ObsSetupViewState extends State<ObsSetupView> {
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _connect() => context.read<StreamSettingsBloc>().add(
    StreamSettingsEvent.passwordSubmitted(password: _password.text),
  );

  @override
  Widget build(BuildContext context) {
    final refused = widget.state.obs.phase == ObsPhase.refused;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        const SetupStep(
          number: 1,
          title: 'Turn on the server in OBS',
          text:
              'Open Tools, then WebSocket Server Settings, and tick Enable '
              'WebSocket server.',
        ),
        const SetupStep(
          number: 2,
          title: 'Copy the password',
          text:
              'In the same window, press Show Connect Info and copy the '
              'server password.',
        ),
        SetupStep(
          number: 3,
          title: 'Paste it here',
          text: 'It stays on this PC.',
          action: _field(refused),
        ),
        if (widget.state.problem case final problem?)
          StatusLine(text: problem, color: AppColors.alert),
        if (refused)
          const StatusLine(
            text:
                "OBS didn't accept that password. Copy it again from Show "
                'Connect Info.',
            color: AppColors.alert,
          )
        else
          const StatusLine(
            text: 'Waiting for OBS',
            color: AppColors.textSecondary,
          ),
      ],
    );
  }

  Widget _field(bool refused) {
    final scheme = Theme.of(context).colorScheme;
    final edge = OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(AppSizes.control)),
      borderSide: BorderSide(
        color: refused ? scheme.error : scheme.outlineVariant,
      ),
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: AppSizes.passwordField),
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: TextField(
              controller: _password,
              obscureText: true,
              autocorrect: false,
              enableSuggestions: false,
              onSubmitted: (_) => _connect(),
              decoration: InputDecoration(
                hintText: 'Server password',
                fillColor: scheme.surface,
                isDense: true,
                enabledBorder: edge,
                border: edge,
              ),
            ),
          ),
          FilledButton(onPressed: _connect, child: const Text('Connect')),
        ],
      ),
    );
  }
}
