import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/theme/app_colors.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/device_model/device_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/widgets/app_empty_state.dart';
import 'package:docket/widgets/confirm_forget_dialog.dart';
import 'package:docket/widgets/device_row.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PairedPcsScreen extends StatelessWidget {
  const PairedPcsScreen({super.key});

  Future<void> _forget(BuildContext context, PairedPcModel pc) async {
    final bloc = context.read<PhoneLinkBloc>();
    if (await confirmForget(context, pc.name)) {
      bloc.add(PhoneLinkEvent.pcForgotten(id: pc.id));
    }
  }

  @override
  Widget build(BuildContext context) => SubPage(
    title: 'Paired PCs',
    child: BlocBuilder<PhoneLinkBloc, PhoneLinkState>(
      builder: (context, state) {
        final status = state is PhoneLinkSuccess ? state.status : null;
        final pcs = status?.pairedPcs ?? const <PairedPcModel>[];
        if (pcs.isEmpty) {
          return const AppEmptyState(
            icon: Icons.desktop_windows_rounded,
            message: 'No paired PCs yet.',
          );
        }
        return Column(
          spacing: AppSpacing.s,
          children: [
            for (final pc in pcs)
              _row(
                context,
                pc,
                connected:
                    status?.phase == PhoneLinkPhase.connected &&
                    status?.pcId == pc.id,
              ),
          ],
        );
      },
    ),
  );

  Widget _row(
    BuildContext context,
    PairedPcModel pc, {
    required bool connected,
  }) => DeviceRow(
    icon: Icons.desktop_windows_rounded,
    name: pc.name,
    detail: connected ? 'Connected' : 'Not connected',
    detailColor: connected ? AppColors.ok : null,
    actions: [
      FilledButton.tonal(
        onPressed: () => _forget(context, pc),
        child: const Text('Forget'),
      ),
    ],
  );
}
