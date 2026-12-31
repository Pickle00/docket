part of 'desk_bloc.dart';

@freezed
abstract class DeskEvent with _$DeskEvent {
  const factory DeskEvent.started() = DeskStarted;
  const factory DeskEvent.controlPressed({required MusicCommand command}) =
      DeskControlPressed;
}
