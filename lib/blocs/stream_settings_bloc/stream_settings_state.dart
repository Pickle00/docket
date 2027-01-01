part of 'stream_settings_bloc.dart';

@freezed
abstract class StreamSettingsState with _$StreamSettingsState {
  const factory StreamSettingsState.initial() = StreamSettingsInitial;
  const factory StreamSettingsState.loading() = StreamSettingsLoading;
  const factory StreamSettingsState.success({
    required ObsModel obs,
    required ObsSettingsModel settings,
    String? problem,
  }) = StreamSettingsSuccess;
  const factory StreamSettingsState.error({required String error}) =
      StreamSettingsError;
}
