part of 'startup_bloc.dart';

@freezed
abstract class StartupEvent with _$StartupEvent {
  const factory StartupEvent.started() = StartupStarted;
  const factory StartupEvent.toggled({required bool enabled}) = StartupToggled;
}
