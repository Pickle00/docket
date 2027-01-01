part of 'desk_place_bloc.dart';

@freezed
abstract class DeskPlaceState with _$DeskPlaceState {
  const factory DeskPlaceState.initial() = DeskPlaceInitial;
  const factory DeskPlaceState.loading() = DeskPlaceLoading;
  const factory DeskPlaceState.success({required DeskPlaceModel place}) =
      DeskPlaceSuccess;
  const factory DeskPlaceState.error({required String error}) = DeskPlaceError;
}
