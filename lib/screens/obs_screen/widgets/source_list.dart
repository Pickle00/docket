import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/desk/stream/scene_badge.dart';
import 'package:docket/widgets/switch_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Which sounds and cameras get a button on the phone, and the stream timer.
class SourceList extends StatelessWidget {
  const SourceList({required this.state, super.key});

  final StreamSettingsSuccess state;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final sources = state.obs.sources;
    final chosen = {
      for (final source in chosenSources(state.obs, state.settings)) source.key,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.s,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSizes.control),
          child: Row(
            spacing: AppSpacing.s,
            children: [
              Expanded(
                child: Text(
                  'Sound and camera from OBS',
                  style: text.titleMedium,
                ),
              ),
              Text(
                '${chosen.length} of $maxSources chosen',
                style: text.bodySmall,
              ),
            ],
          ),
        ),
        AppPanel(
          child: sources.isEmpty
              ? Text('Open OBS to see them.', style: text.bodySmall)
              : Column(
                  spacing: AppSpacing.xs,
                  children: [
                    for (final source in sources)
                      _row(
                        context,
                        source,
                        chosen: chosen.contains(source.key),
                        full: chosen.length >= maxSources,
                      ),
                  ],
                ),
        ),
        const SizedBox(height: AppSpacing.xs),
        AppPanel(
          child: SwitchRow(
            title: 'Stream timer on every screen',
            detail: 'Shows while you are live',
            value: state.settings.timerEverywhere,
            onChanged: (enabled) => context.read<StreamSettingsBloc>().add(
              StreamSettingsEvent.timerToggled(enabled: enabled),
            ),
          ),
        ),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    ObsSourceModel source, {
    required bool chosen,
    required bool full,
  }) {
    final theme = Theme.of(context);
    final look = sourceLook(source);
    final off = full && !chosen;
    return MergeSemantics(
      child: Row(
        spacing: AppSpacing.m,
        children: [
          SceneBadge(
            icon: look.icon,
            color: look.color,
            size: AppSizes.sceneRowBadge,
            radius: AppSizes.sceneRowBadgeRadius,
          ),
          Expanded(
            child: Text(
              source.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: off
                  ? theme.textTheme.labelLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    )
                  : theme.textTheme.labelLarge,
            ),
          ),
          Switch(
            value: chosen,
            onChanged: off
                ? null
                : (value) => context.read<StreamSettingsBloc>().add(
                    StreamSettingsEvent.sourceChosen(
                      key: source.key,
                      chosen: value,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
