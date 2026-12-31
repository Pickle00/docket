import 'package:docket/blocs/phone_link_bloc/phone_link_bloc.dart';
import 'package:docket/core/router/app_routes.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/screens/phone_settings_screen/widgets/night_setting.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/sub_page.dart';
import 'package:docket/widgets/switch_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// Settings of the phone, opened from the display.
class PhoneSettingsScreen extends StatelessWidget {
  const PhoneSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => SubPage(
    title: 'Settings',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.m,
      children: [
        const NightSetting(),
        AppPanel(
          child: BlocSelector<PhoneLinkBloc, PhoneLinkState, bool>(
            selector: (state) =>
                state is PhoneLinkSuccess && state.status.visible,
            builder: (context, visible) => SwitchRow(
              title: 'Visible to PCs',
              detail: 'Lets a new PC find this phone for 5 minutes',
              value: visible,
              onChanged: (value) => context.read<PhoneLinkBloc>().add(
                PhoneLinkEvent.visibilityChanged(visible: value),
              ),
            ),
          ),
        ),
        FilledButton.tonal(
          onPressed: () => context.push(AppRoutes.pairedPcs),
          child: const Text('Paired PCs'),
        ),
      ],
    ),
  );
}
