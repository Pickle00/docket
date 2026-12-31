import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/services/startup_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'startup_bloc.freezed.dart';
part 'startup_event.dart';
part 'startup_state.dart';

class StartupBloc extends Bloc<StartupEvent, StartupState> {
  StartupBloc({required StartupService startup})
    : _startup = startup,
      super(const StartupState.initial()) {
    on<StartupStarted>((_, emit) {
      emit(const StartupState.loading());
      _emitCurrent(emit, "Docket couldn't read this setting from Windows.");
    });
    on<StartupToggled>(
      (event, emit) => _emitCurrent(
        emit,
        "Windows didn't save this setting. Try again.",
        before: () => _startup.setEnabled(enabled: event.enabled),
      ),
    );
  }

  final StartupService _startup;

  /// Reads the setting back, so the switch always shows what Windows will do.
  void _emitCurrent(
    Emitter<StartupState> emit,
    String problem, {
    void Function()? before,
  }) {
    try {
      before?.call();
      emit(StartupState.success(enabled: _startup.isEnabled()));
    } on StartupException catch (e) {
      emit(
        StartupState.error(
          error: ErrorHandler.formatError(e, customMessage: problem),
        ),
      );
    }
  }
}
