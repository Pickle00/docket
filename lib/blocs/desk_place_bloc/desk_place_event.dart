part of 'desk_place_bloc.dart';

@freezed
abstract class DeskPlaceEvent with _$DeskPlaceEvent {
  const factory DeskPlaceEvent.started() = DeskPlaceStarted;
  const factory DeskPlaceEvent.moved({
    required DeskPanel panel,
    required int page,
  }) = DeskPlaceMoved;
}
