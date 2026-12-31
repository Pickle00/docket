import 'package:docket/blocs/startup_bloc/startup_bloc.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:docket/widgets/switch_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StartupSetting extends StatelessWidget {
  const StartupSetting({super.key});

  @override
  Widget build(BuildContext context) => AppPanel(
    child: BlocBuilder<StartupBloc, StartupState>(
      builder: (context, state) => SwitchRow(
        title: 'Start with Windows',
        detail: state is StartupError
            ? state.error
            : 'Opens quietly in the system tray',
        value: state is StartupSuccess && state.enabled,
        onChanged: state is StartupSuccess || state is StartupError
            ? (enabled) => context.read<StartupBloc>().add(
                StartupEvent.toggled(enabled: enabled),
              )
            : null,
      ),
    ),
  );
}
