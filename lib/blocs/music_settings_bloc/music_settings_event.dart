part of 'music_settings_bloc.dart';

@freezed
abstract class MusicSettingsEvent with _$MusicSettingsEvent {
  const factory MusicSettingsEvent.started() = MusicSettingsStarted;
  const factory MusicSettingsEvent.spotifyToggled({required bool enabled}) =
      SpotifyToggled;
}
