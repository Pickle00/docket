part of 'stream_settings_bloc.dart';

@freezed
abstract class StreamSettingsEvent with _$StreamSettingsEvent {
  const factory StreamSettingsEvent.started() = StreamSettingsStarted;
  const factory StreamSettingsEvent.passwordSubmitted({
    required String password,
  }) = ObsPasswordSubmitted;
  const factory StreamSettingsEvent.disconnected() = ObsDisconnected;

  /// OBS has scenes that have no looks of their own saved yet.
  const factory StreamSettingsEvent.scenesFound() = ObsScenesFound;

  /// [to] counts the list after the scene was taken out of [from].
  const factory StreamSettingsEvent.sceneMoved({
    required int from,
    required int to,
  }) = ObsSceneMoved;
  const factory StreamSettingsEvent.sceneShown({
    required String key,
    required bool shown,
  }) = ObsSceneShown;

  /// A null [name] goes back to the name from OBS.
  const factory StreamSettingsEvent.sceneEdited({
    required String key,
    String? name,
    required SceneIcon icon,
    required int color,
  }) = ObsSceneEdited;
  const factory StreamSettingsEvent.sourceChosen({
    required String key,
    required bool chosen,
  }) = ObsSourceChosen;
  const factory StreamSettingsEvent.timerToggled({required bool enabled}) =
      ObsTimerToggled;
  const factory StreamSettingsEvent.refreshed() = ObsRefreshed;
}
