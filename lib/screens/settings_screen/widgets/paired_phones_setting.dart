import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/widgets/app_empty_state.dart';
import 'package:docket/widgets/confirm_forget_dialog.dart';
import 'package:docket/widgets/device_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PairedPhonesSetting extends StatelessWidget {
  const PairedPhonesSetting({super.key});

  Future<void> _forget(BuildContext context, PairedPhoneModel phone) async {
    final bloc = context.read<DesktopLinkBloc>();
    if (await confirmForget(context, phone.name)) {
      bloc.add(DesktopLinkEvent.phoneForgotten(id: phone.id));
    }
  }

  void _connect(BuildContext context, PairedPhoneModel phone) {
    context.read<DesktopLinkBloc>().add(
      DesktopLinkEvent.pairedPhoneSelected(id: phone.id),
    );
    context.go(AppRoutes.desktopLink);
  }

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<DesktopLinkBloc, DesktopLinkState>(
        builder: (context, state) {
          final status = state is DesktopLinkSuccess ? state.status : null;
          final phones = status?.pairedPhones ?? const <PairedPhoneModel>[];
          if (phones.isEmpty) {
            return const AppEmptyState(
              icon: Icons.stay_current_landscape_rounded,
              message: 'No paired phones yet.',
            );
          }
          return Column(
            spacing: AppSpacing.s,
            children: [
              for (final phone in phones)
                _row(
                  context,
                  phone,
                  connected:
                      status?.phase == DesktopLinkPhase.connected &&
                      status?.phoneId == phone.id,
                ),
            ],
          );
        },
      );

  Widget _row(
    BuildContext context,
    PairedPhoneModel phone, {
    required bool connected,
  }) => DeviceRow(
    icon: Icons.stay_current_landscape_rounded,
    name: phone.name,
    detail: connected ? 'Connected' : 'Not connected',
    detailColor: connected ? AppColors.ok : null,
    actions: [
      if (!connected)
        FilledButton(
          onPressed: () => _connect(context, phone),
          child: const Text('Connect'),
        ),
      FilledButton.tonal(
        onPressed: () => _forget(context, phone),
        child: const Text('Forget'),
      ),
    ],
  );
}
