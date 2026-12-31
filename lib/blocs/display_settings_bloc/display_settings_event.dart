part of 'display_settings_bloc.dart';

@freezed
abstract class DisplaySettingsEvent with _$DisplaySettingsEvent {
  const factory DisplaySettingsEvent.started() = DisplaySettingsStarted;
  const factory DisplaySettingsEvent.changed({
    required DisplaySettingsModel settings,
  }) = DisplaySettingsChanged;
}
