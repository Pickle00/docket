import 'dart:convert';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/services/browser_extension_service.dart';
import 'package:docket/core/services/youtube_music_service.dart';
import 'package:docket/models/extension_link_model/extension_link_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/repositories/music_settings_repo/music_settings_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'youtube_setup_bloc.freezed.dart';
part 'youtube_setup_event.dart';
part 'youtube_setup_state.dart';

/// Makes the key for the browser extension and follows whether it connected.
class YoutubeSetupBloc extends Bloc<YoutubeSetupEvent, YoutubeSetupState> {
  YoutubeSetupBloc({
    required MusicSettingsRepo repo,
    required YoutubeMusicService youtube,
    required BrowserExtensionService extension,
  }) : _repo = repo,
       _youtube = youtube,
       _extension = extension,
       super(const YoutubeSetupState.initial()) {
    on<YoutubeSetupStarted>(_onStarted);
    on<YoutubeKeyCopied>(_onKeyCopied);
    on<YoutubeFolderOpened>(_onFolderOpened);
    on<YoutubeDisconnected>(_onDisconnected);
  }

  final MusicSettingsRepo _repo;
  final YoutubeMusicService _youtube;
  final BrowserExtensionService _extension;

  Future<void> _onStarted(
    YoutubeSetupStarted event,
    Emitter<YoutubeSetupState> emit,
  ) async {
    emit(const YoutubeSetupState.loading());
    try {
      await _key();
    } on StorageException catch (e) {
      emit(
        YoutubeSetupState.error(
          error: ErrorHandler.formatError(
            e,
            customMessage: "Couldn't make the key for the extension.",
          ),
        ),
      );
      return;
    }
    await Future.wait([
      emit.forEach(
        _youtube.link,
        onData: (link) {
          final state = this.state;
          return state is YoutubeSetupSuccess
              ? state.copyWith(link: link)
              : YoutubeSetupState.success(link: link);
        },
      ),
      emit.forEach(
        _youtube.watch(),
        onData: (player) {
          final state = this.state;
          return state is YoutubeSetupSuccess
              ? state.copyWith(player: player)
              : state;
        },
      ),
    ]);
  }

  Future<void> _onDisconnected(
    YoutubeDisconnected event,
    Emitter<YoutubeSetupState> emit,
  ) => _try(emit, "Couldn't disconnect the extension.", () async {
    await _repo.save((await _repo.load()).copyWith(youtubeKey: null));
  });

  /// Made the first time it is needed. Docket listens from then on.
  Future<String> _key() async {
    final settings = await _repo.load();
    if (settings.youtubeKey case final key?) return key;
    final key = base64Url.encode(LinkSecurity.randomBytes(32));
    await _repo.save(settings.copyWith(youtubeKey: key));
    return key;
  }

  Future<void> _onKeyCopied(
    YoutubeKeyCopied event,
    Emitter<YoutubeSetupState> emit,
  ) => _try(emit, "Couldn't copy the key.", () async {
    await _extension.copy(await _key());
  }, copied: true);

  Future<void> _onFolderOpened(
    YoutubeFolderOpened event,
    Emitter<YoutubeSetupState> emit,
  ) => _try(emit, "Couldn't open the folder.", _extension.showFolder);

  Future<void> _try(
    Emitter<YoutubeSetupState> emit,
    String failure,
    Future<void> Function() action, {
    bool copied = false,
  }) async {
    String? problem;
    try {
      await action();
    } on StorageException catch (e) {
      problem = ErrorHandler.formatError(e, customMessage: failure);
    } on ExtensionSetupException catch (e) {
      problem = ErrorHandler.formatError(e, customMessage: failure);
    }
    final state = this.state;
    if (state is! YoutubeSetupSuccess) return;
    emit(
      state.copyWith(
        copied: state.copied || copied && problem == null,
        problem: problem,
      ),
    );
  }
}
