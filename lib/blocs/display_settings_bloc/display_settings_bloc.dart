import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/models/display_settings_model/display_settings_model.dart';
import 'package:docket/repositories/display_settings_repo/display_settings_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'display_settings_bloc.freezed.dart';
part 'display_settings_event.dart';
part 'display_settings_state.dart';

class DisplaySettingsBloc
    extends Bloc<DisplaySettingsEvent, DisplaySettingsState> {
  DisplaySettingsBloc({required DisplaySettingsRepo repo})
    : _repo = repo,
      super(const DisplaySettingsState.initial()) {
    on<DisplaySettingsStarted>(_onStarted);
    on<DisplaySettingsChanged>(_onChanged);
  }

  final DisplaySettingsRepo _repo;

  Future<void> _onStarted(
    DisplaySettingsStarted event,
    Emitter<DisplaySettingsState> emit,
  ) async {
    emit(const DisplaySettingsState.loading());
    try {
      emit(DisplaySettingsState.success(settings: await _repo.load()));
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't read the display settings."));
    }
  }

  Future<void> _onChanged(
    DisplaySettingsChanged event,
    Emitter<DisplaySettingsState> emit,
  ) async {
    emit(DisplaySettingsState.success(settings: event.settings));
    try {
      await _repo.save(event.settings);
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't save the display settings."));
    }
  }

  DisplaySettingsState _failed(Object error, String message) =>
      DisplaySettingsState.error(
        error: ErrorHandler.formatError(error, customMessage: message),
      );
}
