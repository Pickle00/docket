import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// How long the stream has been live, and the way to its settings. Gone while
/// it is not live.
class LiveChip extends StatelessWidget {
  const LiveChip({super.key});

  @override
  Widget build(BuildContext context) {
    // Nothing is rebuilt for a window that is closed to the tray.
    if (!TickerMode.valuesOf(context).enabled) return const SizedBox.shrink();
    return BlocSelector<DeskBloc, DeskState, int?>(
      selector: (state) {
        final stream = state is DeskSuccess ? state.desk.stream : null;
        return stream != null && stream.live ? stream.liveMs : null;
      },
      builder: (context, liveMs) {
        if (liveMs == null) return const SizedBox.shrink();
        return FilledButton.icon(
          onPressed: () => context.push(AppRoutes.obs),
          style: FilledButton.styleFrom(
            backgroundColor: Color.alphaBlend(
              AppColors.alert.withValues(alpha: AppSizes.chipTint),
              AppColors.screen,
            ),
            foregroundColor: AppColors.text,
          ),
          icon: const Icon(
            Icons.circle,
            size: AppSizes.dot,
            color: AppColors.alert,
          ),
          label: Text('Live ${formatSongTime(liveMs)}'),
        );
      },
    );
  }
}
