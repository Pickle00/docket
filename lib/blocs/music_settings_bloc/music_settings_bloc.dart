import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/services/youtube_music_service.dart';
import 'package:docket/models/extension_link_model/extension_link_model.dart';
import 'package:docket/models/music_settings_model/music_settings_model.dart';
import 'package:docket/repositories/music_settings_repo/music_settings_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'music_settings_bloc.freezed.dart';
part 'music_settings_event.dart';
part 'music_settings_state.dart';

class MusicSettingsBloc extends Bloc<MusicSettingsEvent, MusicSettingsState> {
  MusicSettingsBloc({
    required MusicSettingsRepo repo,
    required YoutubeMusicService youtube,
  }) : _repo = repo,
       _youtube = youtube,
       super(const MusicSettingsState.initial()) {
    on<MusicSettingsStarted>(_onStarted);
    on<SpotifyToggled>(_onSpotifyToggled);
  }

  final MusicSettingsRepo _repo;
  final YoutubeMusicService _youtube;

  Future<void> _onStarted(
    MusicSettingsStarted event,
    Emitter<MusicSettingsState> emit,
  ) async {
    emit(const MusicSettingsState.loading());
    try {
      emit(MusicSettingsState.success(settings: await _repo.load()));
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't read the music settings."));
      return;
    }
    await emit.forEach(
      _youtube.link,
      onData: (link) {
        final state = this.state;
        return state is MusicSettingsSuccess
            ? state.copyWith(youtubeLinked: link == ExtensionLink.linked)
            : state;
      },
    );
  }

  Future<void> _onSpotifyToggled(
    SpotifyToggled event,
    Emitter<MusicSettingsState> emit,
  ) async {
    try {
      final settings = (await _repo.load()).copyWith(spotify: event.enabled);
      await _repo.save(settings);
      final state = this.state;
      emit(
        MusicSettingsState.success(
          settings: settings,
          youtubeLinked: state is MusicSettingsSuccess && state.youtubeLinked,
        ),
      );
    } on StorageException catch (e) {
      emit(_failed(e, "Couldn't save the music settings."));
    }
  }

  MusicSettingsState _failed(Object error, String message) =>
      MusicSettingsState.error(
        error: ErrorHandler.formatError(error, customMessage: message),
      );
}
