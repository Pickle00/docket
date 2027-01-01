import 'package:docket/blocs/display_settings_bloc/display_settings_bloc.dart';
import 'package:docket/core/theme/app_spacing.dart';
import 'package:docket/core/utils/date_utils.dart';
import 'package:docket/models/display_settings_model/display_settings_model.dart';
import 'package:docket/widgets/app_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Night mode: off, on, or between two times.
class NightSetting extends StatelessWidget {
  const NightSetting({super.key});

  void _save(BuildContext context, DisplaySettingsModel settings) => context
      .read<DisplaySettingsBloc>()
      .add(DisplaySettingsEvent.changed(settings: settings));

  Future<void> _pickTime(
    BuildContext context,
    int minutes,
    DisplaySettingsModel Function(int minutes) change,
  ) async {
    final bloc = context.read<DisplaySettingsBloc>();
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
    );
    if (time == null) return;
    bloc.add(
      DisplaySettingsEvent.changed(
        settings: change(time.hour * 60 + time.minute),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AppPanel(
    padding: const EdgeInsets.all(AppSpacing.m),
    child: BlocBuilder<DisplaySettingsBloc, DisplaySettingsState>(
      builder: (context, state) {
        final text = Theme.of(context).textTheme;
        if (state is DisplaySettingsError) {
          return Text(state.error, style: text.bodyMedium);
        }
        final settings = state is DisplaySettingsSuccess
            ? state.settings
            : const DisplaySettingsModel();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.s,
          children: [
            Text('Night mode', style: text.titleMedium),
            Text(
              'A dim red display that is easy on the eyes.',
              style: text.bodySmall,
            ),
            SegmentedButton<NightMode>(
              segments: const [
                ButtonSegment(value: NightMode.off, label: Text('Off')),
                ButtonSegment(value: NightMode.on, label: Text('On')),
                ButtonSegment(
                  value: NightMode.scheduled,
                  label: Text('Schedule'),
                ),
              ],
              selected: {settings.night},
              onSelectionChanged: (selected) =>
                  _save(context, settings.copyWith(night: selected.first)),
            ),
            if (settings.night == NightMode.scheduled)
              Wrap(
                spacing: AppSpacing.m,
                runSpacing: AppSpacing.s,
                children: [
                  FilledButton.tonal(
                    onPressed: () => _pickTime(
                      context,
                      settings.nightFrom,
                      (minutes) => settings.copyWith(nightFrom: minutes),
                    ),
                    child: Text('From ${formatTimeOfDay(settings.nightFrom)}'),
                  ),
                  FilledButton.tonal(
                    onPressed: () => _pickTime(
                      context,
                      settings.nightTo,
                      (minutes) => settings.copyWith(nightTo: minutes),
                    ),
                    child: Text('To ${formatTimeOfDay(settings.nightTo)}'),
                  ),
                ],
              ),
          ],
        );
      },
    ),
  );
}
