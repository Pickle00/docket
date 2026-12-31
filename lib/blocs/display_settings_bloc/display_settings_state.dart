part of 'display_settings_bloc.dart';

@freezed
abstract class DisplaySettingsState with _$DisplaySettingsState {
  const factory DisplaySettingsState.initial() = DisplaySettingsInitial;
  const factory DisplaySettingsState.loading() = DisplaySettingsLoading;
  const factory DisplaySettingsState.success({
    required DisplaySettingsModel settings,
  }) = DisplaySettingsSuccess;
  const factory DisplaySettingsState.error({required String error}) =
      DisplaySettingsError;
}
