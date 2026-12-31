import 'package:docket/blocs/desktop_link_bloc/desktop_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/link_utils.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AddPhoneScreen extends StatefulWidget {
  const AddPhoneScreen({super.key});

  @override
  State<AddPhoneScreen> createState() => _AddPhoneScreenState();
}

class _AddPhoneScreenState extends State<AddPhoneScreen> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _address = TextEditingController();

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_form.currentState?.validate() ?? false)) return;
    context.read<DesktopLinkBloc>().add(
      DesktopLinkEvent.addressSubmitted(address: _address.text),
    );
    context.go(AppRoutes.desktopLink);
  }

  @override
  Widget build(BuildContext context) => SubPage(
    title: 'Add by address',
    child: Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.l,
        children: [
          Text(
            'Some networks hide devices from each other. Type the address '
            'shown in Docket on your phone.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          TextFormField(
            controller: _address,
            autofocus: true,
            style: Theme.of(context).textTheme.titleMedium,
            decoration: const InputDecoration(
              labelText: 'Phone address',
              hintText: '192.168.1.24',
            ),
            validator: (value) => isPhoneAddress(value ?? '')
                ? null
                : 'Type an address like 192.168.1.24',
            onFieldSubmitted: (_) => _submit(),
          ),
          FilledButton(onPressed: _submit, child: const Text('Connect')),
        ],
      ),
    ),
  );
}
