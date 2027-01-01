part of 'desk_bloc.dart';

@freezed
abstract class DeskEvent with _$DeskEvent {
  const factory DeskEvent.started() = DeskStarted;
  const factory DeskEvent.controlPressed({required MusicCommand command}) =
      DeskControlPressed;
  const factory DeskEvent.levelChanged({
    required int channel,
    required int level,
  }) = DeskLevelChanged;
  const factory DeskEvent.muteChanged({
    required int channel,
    required bool muted,
  }) = DeskMuteChanged;
  const factory DeskEvent.appsWatched({required bool watching}) =
      DeskAppsWatched;
  const factory DeskEvent.streamCommanded({required StreamCommand command}) =
      DeskStreamCommanded;
}
