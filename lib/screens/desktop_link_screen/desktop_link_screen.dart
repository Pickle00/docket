import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desktop_link_screen/widgets/connected_view.dart';
import 'package:docket/screens/desktop_link_screen/widgets/find_phone_view.dart';
import 'package:docket/screens/desktop_link_screen/widgets/link_interrupted_views.dart';
import 'package:docket/screens/desktop_link_screen/widgets/link_step_views.dart';
import 'package:docket/widgets/app_error_view.dart';
import 'package:docket/widgets/app_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DesktopLinkScreen extends StatelessWidget {
  const DesktopLinkScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: BlocBuilder<DesktopLinkBloc, DesktopLinkState>(
        builder: (context, state) {
          final (name, view) = switch (state) {
            DesktopLinkSuccess(:final status) => (
              status.phase.name,
              _view(status),
            ),
            DesktopLinkError(:final error) => (
              'error',
              AppErrorView(
                message: error,
                onRetry: () => context.read<DesktopLinkBloc>().add(
                  const DesktopLinkEvent.started(),
                ),
              ),
            ),
            _ => ('starting', const AppLoadingIndicator.startup()),
          };
          return AnimatedSwitcher(
            duration: AppMotion.medium,
            switchInCurve: AppMotion.enter,
            switchOutCurve: AppMotion.exit,
            child: KeyedSubtree(key: ValueKey(name), child: view),
          );
        },
      ),
    ),
  );

  Widget _view(DesktopLinkStatusModel status) => switch (status.phase) {
    DesktopLinkPhase.finding => FindPhoneView(status: status),
    DesktopLinkPhase.connecting => ConnectingView(status: status),
    DesktopLinkPhase.comparing => CompareNumbersView(status: status),
    DesktopLinkPhase.connected => ConnectedView(status: status),
    DesktopLinkPhase.reconnecting => ReconnectingView(status: status),
    DesktopLinkPhase.identityChanged => IdentityChangedView(status: status),
  };
}
