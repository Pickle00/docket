import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desktop_link_screen/widgets/desk_preview.dart';
import 'package:docket/screens/desktop_link_screen/widgets/live_chip.dart';
import 'package:docket/screens/desktop_link_screen/widgets/now_cards.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// What the phone shows, and what is being sent to it.
class ConnectedView extends StatelessWidget {
  const ConnectedView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppSizes.connectedWidth),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.l,
          children: [const DeskPreview(), _header(context), const NowCards()],
        ),
      ),
    ),
  );

  Widget _header(BuildContext context) => Row(
    spacing: AppSpacing.m,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              status.phoneName ?? 'Phone',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const StatusLine(text: 'Connected', color: AppColors.ok),
          ],
        ),
      ),
      IconButton(
        tooltip: 'Settings',
        onPressed: () => context.push(AppRoutes.settings),
        icon: const Icon(Icons.tune_rounded),
      ),
      const LiveChip(),
      FilledButton.tonal(
        onPressed: () => context.read<DesktopLinkBloc>().add(
          const DesktopLinkEvent.disconnected(),
        ),
        child: const Text('Disconnect'),
      ),
    ],
  );
}
