import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/screens/desktop_link_screen/widgets/phone_drawing.dart';
import 'package:docket/widgets/action_row.dart';
import 'package:docket/widgets/page_intro.dart';
import 'package:docket/widgets/split_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void _send(BuildContext context, DesktopLinkEvent event) =>
    context.read<DesktopLinkBloc>().add(event);

class ConnectingView extends StatelessWidget {
  const ConnectingView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  @override
  Widget build(BuildContext context) => SplitPage(
    drawing: const PhoneDrawing(
      active: false,
      child: CircularProgressIndicator(semanticsLabel: 'Connecting'),
    ),
    children: [
      PageIntro(
        title: 'Connecting to ${status.phoneName ?? 'the phone'}',
        text: 'This takes a few seconds.',
      ),
      ActionRow(
        children: [
          FilledButton.tonal(
            onPressed: () =>
                _send(context, const DesktopLinkEvent.disconnected()),
            child: const Text('Cancel'),
          ),
        ],
      ),
    ],
  );
}

class CompareNumbersView extends StatelessWidget {
  const CompareNumbersView({required this.status, super.key});

  final DesktopLinkStatusModel status;

  @override
  Widget build(BuildContext context) {
    final phone = status.phoneName ?? 'your phone';
    final code = status.code ?? '';
    return SplitPage(
      drawing: PhoneDrawing(
        child: Text(
          formatPairingCode(code),
          semanticsLabel: code.split('').join(' '),
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
      children: [
        PageIntro(
          title: 'Do the numbers match?',
          text: status.confirmedHere
              ? 'Now press They match on $phone.'
              : '$phone should show this same number. If it shows another '
                    'one, or none, cancel.',
        ),
        ActionRow(
          children: [
            FilledButton(
              onPressed: status.confirmedHere
                  ? null
                  : () =>
                        _send(context, const DesktopLinkEvent.codeConfirmed()),
              child: Text(status.confirmedHere ? 'Waiting' : 'They match'),
            ),
            FilledButton.tonal(
              onPressed: () =>
                  _send(context, const DesktopLinkEvent.disconnected()),
              child: const Text('Cancel'),
            ),
          ],
        ),
      ],
    );
  }
}
