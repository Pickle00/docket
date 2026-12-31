import 'package:docket/blocs/music_settings_bloc/music_settings_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/switch_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MusicSetting extends StatelessWidget {
  const MusicSetting({super.key});

  @override
  Widget build(BuildContext context) => Column(
    spacing: AppSpacing.s,
    children: [
      AppPanel(
        child: BlocBuilder<MusicSettingsBloc, MusicSettingsState>(
          builder: (context, state) => SwitchRow(
            title: 'Spotify',
            detail: state is MusicSettingsError
                ? state.error
                : 'Reads the Spotify desktop app',
            value: state is MusicSettingsSuccess && state.settings.spotify,
            onChanged: state is MusicSettingsSuccess
                ? (enabled) => context.read<MusicSettingsBloc>().add(
                    MusicSettingsEvent.spotifyToggled(enabled: enabled),
                  )
                : null,
          ),
        ),
      ),
      const _YoutubeRow(),
    ],
  );
}

class _YoutubeRow extends StatelessWidget {
  const _YoutubeRow();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AppPanel(
      child: Row(
        spacing: AppSpacing.m,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YouTube Music', style: text.titleMedium),
                Text(
                  'Needs the Docket browser extension',
                  style: text.bodySmall,
                ),
              ],
            ),
          ),
          FilledButton.tonal(
            onPressed: () => context.push(AppRoutes.youtubeSetup),
            child: const Text('Set up'),
          ),
        ],
      ),
    );
  }
}
