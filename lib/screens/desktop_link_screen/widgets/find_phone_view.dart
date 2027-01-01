import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/link_status_utils.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desktop_link_screen/widgets/search_drawing.dart';
import 'package:docket/widgets/device_row.dart';
import 'package:docket/widgets/page_intro.dart';
import 'package:docket/widgets/split_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class FindPhoneView extends StatelessWidget {
  const FindPhoneView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  static const List<String> _checks = [
    'Docket is open on the screen',
    'Visible to PCs is on',
    'It uses the same Wi-Fi as this PC',
  ];

  @override
  Widget build(BuildContext context) {
    final phones = listedPhones(status);
    return SplitPage(
      drawing: const SearchDrawing(),
      children: [
        if (phones.isEmpty)
          const PageIntro(
            title: 'Looking for your phone',
            text: 'Nothing yet. Check these on your phone:',
          )
        else
          const PageIntro(
            title: 'Find your phone',
            text:
                'Open Docket on your phone and turn on Visible to PCs. '
                'Both need the same Wi-Fi.',
          ),
        if (status.problem case final problem?)
          _ProblemLine(text: desktopProblemText(problem, status.phoneName)),
        if (phones.isEmpty)
          Column(
            spacing: AppSpacing.m,
            children: [
              for (final (index, check) in _checks.indexed)
                _CheckLine(number: index + 1, text: check),
            ],
          )
        else
          Column(
            spacing: AppSpacing.s,
            children: [
              for (final (:phone, :name, :paired) in phones)
                DeviceRow(
                  icon: Icons.stay_current_landscape_rounded,
                  name: name,
                  detail: paired ? 'Already paired' : 'Ready to pair',
                  detailColor: paired ? null : AppColors.ok,
                  actions: [
                    FilledButton(
                      onPressed: () => context.read<DesktopLinkBloc>().add(
                        DesktopLinkEvent.phoneSelected(phone: phone),
                      ),
                      child: const Text('Connect'),
                    ),
                  ],
                ),
            ],
          ),
        Wrap(
          spacing: AppSpacing.s,
          runSpacing: AppSpacing.s,
          children: [
            FilledButton.tonal(
              onPressed: () => context.push(AppRoutes.addPhone),
              child: const Text('Add by address'),
            ),
            FilledButton.tonal(
              onPressed: () => context.push(AppRoutes.settings),
              child: const Text('Settings'),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProblemLine extends StatelessWidget {
  const _ProblemLine({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.s,
      children: [
        const Icon(
          Icons.error_outline_rounded,
          size: AppSizes.iconSmall,
          color: AppColors.waiting,
        ),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    ),
  );
}

class _CheckLine extends StatelessWidget {
  const _CheckLine({required this.number, required this.text});

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      spacing: AppSpacing.m,
      children: [
        CircleAvatar(
          radius: AppSizes.badge / 2,
          backgroundColor: theme.colorScheme.surfaceContainer,
          child: Text(
            '$number',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
          ),
        ),
        Expanded(child: Text(text, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}
