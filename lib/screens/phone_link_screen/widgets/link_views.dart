import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneCompareView extends StatelessWidget {
  const PhoneCompareView({required this.status, super.key});

  final PhoneLinkStatusModel status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final code = status.code ?? '';
    final pc = status.pcName ?? 'the PC';
    return _Centered(
      children: [
        Text(
          status.confirmedHere
              ? 'Now press They match on $pc'
              : 'Does $pc show the same number?',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge,
        ),
        FittedBox(
          child: Text(
            formatPairingCode(code),
            semanticsLabel: code.split('').join(' '),
            style: theme.textTheme.displayLarge,
          ),
        ),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.m,
          runSpacing: AppSpacing.s,
          children: [
            FilledButton(
              onPressed: status.confirmedHere
                  ? null
                  : () => context.read<PhoneLinkBloc>().add(
                      const PhoneLinkEvent.codeConfirmed(),
                    ),
              child: Text(status.confirmedHere ? 'Waiting' : 'They match'),
            ),
            FilledButton.tonal(
              onPressed: () => context.read<PhoneLinkBloc>().add(
                const PhoneLinkEvent.codeRejected(),
              ),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ],
    );
  }
}

class _Centered extends StatelessWidget {
  const _Centered({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.l),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.l,
        children: children,
      ),
    ),
  );
}
