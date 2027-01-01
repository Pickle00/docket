import 'package:docket/blocs/stream_settings_bloc/stream_settings_bloc.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/screens/obs_screen/widgets/scene_list.dart';
import 'package:docket/screens/obs_screen/widgets/source_list.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Whether OBS is there, and the way to forget its password.
class StreamingStatus extends StatelessWidget {
  const StreamingStatus({required this.state, super.key});

  final StreamSettingsSuccess state;

  @override
  Widget build(BuildContext context) {
    final ready = state.obs.phase == ObsPhase.ready;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.m,
      children: [
        StatusLine(
          text: ready ? 'Connected to OBS' : 'Waiting for OBS',
          color: ready ? AppColors.ok : AppColors.textSecondary,
        ),
        FilledButton.tonal(
          onPressed: () => context.read<StreamSettingsBloc>().add(
            const StreamSettingsEvent.disconnected(),
          ),
          child: const Text('Disconnect'),
        ),
      ],
    );
  }
}

/// The scenes on the left, sounds and cameras on the right.
class StreamingView extends StatelessWidget {
  const StreamingView({required this.state, super.key});

  final StreamSettingsSuccess state;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: AppSpacing.l,
    children: [
      if (state.problem case final problem?)
        StatusLine(text: problem, color: AppColors.alert),
      LayoutBuilder(
        builder: (context, constraints) {
          final scenes = SceneList(state: state);
          final sources = SourceList(state: state);
          return constraints.maxWidth < AppSizes.compactBreakpoint
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.l,
                  children: [scenes, sources],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.m,
                  children: [
                    Expanded(child: scenes),
                    Expanded(child: sources),
                  ],
                );
        },
      ),
      Text(
        'Drag to change the order. The first four are on the stream screen, '
        'and your phone holds up to 12. Names come from OBS. The pencil '
        'changes a name, icon or colour, and refresh adds new scenes.',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  );
}
