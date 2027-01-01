import 'package:docket/blocs/desk_bloc/desk_bloc.dart';
import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/theme/app_motion.dart';
import 'package:docket/core/theme/desk_colors.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desk_screen/widgets/desk_display.dart';
import 'package:docket/screens/phone_link_screen/widgets/link_views.dart';
import 'package:docket/screens/phone_link_screen/widgets/waiting_view.dart';
import 'package:docket/widgets/app_error_view.dart';
import 'package:docket/widgets/app_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneLinkScreen extends StatefulWidget {
  const PhoneLinkScreen({super.key});

  @override
  State<PhoneLinkScreen> createState() => _PhoneLinkScreenState();
}

class _PhoneLinkScreenState extends State<PhoneLinkScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () =>
          context.read<PhoneLinkBloc>().add(const PhoneLinkEvent.resumed()),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Whether the display has anything from the PC that is worth keeping up.
    final hasNews = context.select<DeskBloc, bool>(
      (bloc) => bloc.state is DeskSuccess,
    );
    return Scaffold(
      backgroundColor: DeskColors.day.screen,
      body: SafeArea(
        child: BlocBuilder<PhoneLinkBloc, PhoneLinkState>(
          builder: (context, state) {
            final (name, view) = switch (state) {
              PhoneLinkSuccess(:final status) => _view(status, hasNews),
              PhoneLinkError(:final error) => (
                'error',
                AppErrorView(
                  message: error,
                  onRetry: () => context.read<PhoneLinkBloc>().add(
                    const PhoneLinkEvent.started(),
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
  }

  /// A lost connection keeps the display up, as long as that PC is paired.
  (String, Widget) _view(PhoneLinkStatusModel status, bool hasNews) {
    final display = DeskDisplay(pcName: status.pcName ?? 'your PC');
    return switch (status.phase) {
      PhoneLinkPhase.comparing => ('compare', PhoneCompareView(status: status)),
      PhoneLinkPhase.connected => ('desk', display),
      PhoneLinkPhase.waiting when hasNews && status.pairedPcs.isNotEmpty => (
        'desk',
        display,
      ),
      PhoneLinkPhase.waiting => ('waiting', WaitingView(status: status)),
    };
  }
}
