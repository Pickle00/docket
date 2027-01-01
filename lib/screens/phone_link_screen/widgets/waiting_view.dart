import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_radii.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/phone_link_screen/widgets/rename_dialog.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/page_intro.dart';
import 'package:docket/widgets/switch_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Two panels side by side, like the Home page they stand in for.
class WaitingView extends StatelessWidget {
  const WaitingView({required this.status, super.key});

  final PhoneLinkStatusModel status;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final compact = constraints.maxWidth < AppSizes.compactBreakpoint;
      final panels = [_StatePanel(status: status), _PhonePanel(status: status)];
      return SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxHeight - AppSpacing.m * 2,
          ),
          child: compact
              ? Column(spacing: AppSpacing.m, children: panels)
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: AppSpacing.m,
                    children: [
                      for (final panel in panels) Expanded(child: panel),
                    ],
                  ),
                ),
        ),
      );
    },
  );
}

class _StatePanel extends StatelessWidget {
  const _StatePanel({required this.status});

  final PhoneLinkStatusModel status;

  @override
  Widget build(BuildContext context) {
    final pc = status.pcName;
    final paired = status.pairedPcs.isNotEmpty;
    return AppPanel(
      radius: AppRadii.widget,
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.l,
        children: [
          PageIntro(
            title: paired ? 'Waiting for ${pc ?? 'your PC'}' : 'Connect a PC',
            text: paired
                ? 'It connects by itself when Docket runs on the PC and both '
                      'use the same Wi-Fi.'
                : 'Turn on Visible to PCs, then open Docket on your PC and '
                      'choose this phone.',
          ),
          if (paired)
            FilledButton.tonal(
              onPressed: () => context.push(AppRoutes.pairedPcs),
              child: const Text('Paired PCs'),
            ),
        ],
      ),
    );
  }
}

class _PhonePanel extends StatelessWidget {
  const _PhonePanel({required this.status});

  final PhoneLinkStatusModel status;

  Future<void> _rename(BuildContext context) async {
    final bloc = context.read<PhoneLinkBloc>();
    final name = await showRenameDialog(context, status.phoneName);
    if (name != null) bloc.add(PhoneLinkEvent.renamed(name: name));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppPanel(
      radius: AppRadii.widget,
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: AppSpacing.m,
        children: [
          SwitchRow(
            title: 'Visible to PCs',
            detail: status.visible
                ? 'New PCs can find this phone. Turns off after 5 minutes.'
                : 'New PCs cannot find this phone.',
            value: status.visible,
            onChanged: (visible) => context.read<PhoneLinkBloc>().add(
              PhoneLinkEvent.visibilityChanged(visible: visible),
            ),
          ),
          Divider(color: theme.colorScheme.outlineVariant),
          Row(
            spacing: AppSpacing.m,
            children: [
              Expanded(
                child: _Labelled(label: 'Phone name', value: status.phoneName),
              ),
              TextButton(
                onPressed: () => _rename(context),
                child: const Text('Rename'),
              ),
            ],
          ),
          _Labelled(
            label: 'Address',
            value: status.addresses.isEmpty
                ? 'No Wi-Fi'
                : status.addresses.join('\n'),
          ),
        ],
      ),
    );
  }
}

class _Labelled extends StatelessWidget {
  const _Labelled({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.bodySmall),
          Text(value, style: text.titleMedium),
        ],
      ),
    );
  }
}
