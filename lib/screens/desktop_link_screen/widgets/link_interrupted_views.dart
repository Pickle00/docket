import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/link_status_utils.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desktop_link_screen/widgets/phone_drawing.dart';
import 'package:docket/widgets/action_row.dart';
import 'package:docket/widgets/page_intro.dart';
import 'package:docket/widgets/split_page.dart';
import 'package:docket/widgets/status_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

void _send(BuildContext context, DesktopLinkEvent event) =>
    context.read<DesktopLinkBloc>().add(event);

class ReconnectingView extends StatelessWidget {
  const ReconnectingView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  @override
  Widget build(BuildContext context) => SplitPage(
    drawing: PhoneDrawing(
      active: false,
      child: Icon(
        Icons.wifi_find_rounded,
        size: AppSizes.control,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
    children: [
      PageIntro(
        title: status.phoneName ?? 'Phone',
        text: status.problem == DesktopLinkProblem.busy
            ? desktopProblemText(DesktopLinkProblem.busy, status.phoneName)
            : 'Open Docket on your phone. It reconnects by itself on the '
                  'same Wi-Fi.',
      ),
      const StatusLine(
        text: "Not connected. Waiting for the phone.",
        color: AppColors.waiting,
      ),
      ActionRow(
        children: [
          FilledButton.tonal(
            onPressed: () =>
                _send(context, const DesktopLinkEvent.disconnected()),
            child: const Text('Stop'),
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

class IdentityChangedView extends StatelessWidget {
  const IdentityChangedView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  @override
  Widget build(BuildContext context) => SplitPage(
    drawing: PhoneDrawing(
      child: Icon(
        Icons.gpp_maybe_outlined,
        size: AppSizes.control,
        color: Theme.of(context).colorScheme.error,
      ),
    ),
    children: [
      PageIntro(
        title: 'Pair ${status.phoneName ?? 'this phone'} again',
        text:
            "This phone's security key has changed, so Docket didn't connect. "
            "That's normal if you reinstalled the app. If you didn't, another "
            'device may be using its name.',
      ),
      ActionRow(
        children: [
          FilledButton(
            onPressed: () =>
                _send(context, const DesktopLinkEvent.pairAgainRequested()),
            child: const Text('Pair again'),
          ),
          FilledButton.tonal(
            onPressed: () =>
                _send(context, const DesktopLinkEvent.disconnected()),
            child: const Text('Not now'),
          ),
        ],
      ),
    ],
  );
}
