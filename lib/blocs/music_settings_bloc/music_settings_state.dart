part of 'music_settings_bloc.dart';

@freezed
abstract class MusicSettingsState with _$MusicSettingsState {
  const factory MusicSettingsState.initial() = MusicSettingsInitial;
  const factory MusicSettingsState.loading() = MusicSettingsLoading;
  const factory MusicSettingsState.success({
    required MusicSettingsModel settings,
  }) = MusicSettingsSuccess;
  const factory MusicSettingsState.error({required String error}) =
      MusicSettingsError;
}
