part of 'desk_bloc.dart';

@freezed
abstract class DeskState with _$DeskState {
  const factory DeskState.initial() = DeskInitial;

  /// Nothing has arrived yet.
  const factory DeskState.loading() = DeskLoading;
  const factory DeskState.success({required DeskModel desk}) = DeskSuccess;
  const factory DeskState.error({required String error}) = DeskError;
}
