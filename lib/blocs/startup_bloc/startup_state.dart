part of 'startup_bloc.dart';

@freezed
abstract class StartupState with _$StartupState {
  const factory StartupState.initial() = StartupInitial;
  const factory StartupState.loading() = StartupLoading;
  const factory StartupState.success({required bool enabled}) = StartupSuccess;
  const factory StartupState.error({required String error}) = StartupError;
}
