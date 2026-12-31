import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/models/music_settings_model.dart';
import 'package:docket/repositories/music_settings_repo/music_settings_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'music_settings_bloc.freezed.dart';
part 'music_settings_event.dart';
part 'music_settings_state.dart';

class MusicSettingsBloc extends Bloc<MusicSettingsEvent, MusicSettingsState> {
  MusicSettingsBloc({required MusicSettingsRepo repo})
    : _repo = repo,
      super(const MusicSettingsState.initial()) {
    on<MusicSettingsStarted>(_onStarted);
    on<SpotifyToggled>(_onSpotifyToggled);
  }

  final MusicSettingsRepo _repo;

  Future<void> _onStarted(
    MusicSettingsStarted event,
    Emitter<MusicSettingsState> emit,
  ) async {
    emit(const MusicSettingsState.loading());
    try {
      emit(MusicSettingsState.success(settings: await _repo.load()));
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't read the music settings."));
    }
  }

  Future<void> _onSpotifyToggled(
    SpotifyToggled event,
    Emitter<MusicSettingsState> emit,
  ) async {
    try {
      final settings = (await _repo.load()).copyWith(spotify: event.enabled);
      await _repo.save(settings);
      emit(MusicSettingsState.success(settings: settings));
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't save the music settings."));
    }
  }

  MusicSettingsState _failed(Object error, String message) =>
      MusicSettingsState.error(
        error: ErrorHandler.formatError(error, customMessage: message),
      );
}
