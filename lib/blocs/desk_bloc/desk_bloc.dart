import 'package:docket/core/errors/error_handler.dart';
import 'package:docket/core/services/desk_feed.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desk_bloc.freezed.dart';
part 'desk_event.dart';
part 'desk_state.dart';

/// Puts the news from the PC together into what the display shows.
class DeskBloc extends Bloc<DeskEvent, DeskState> {
  DeskBloc({required DeskFeed feed})
    : _feed = feed,
      super(const DeskState.initial()) {
    on<DeskStarted>(_onStarted);
    on<DeskControlPressed>((event, _) => _feed.control(event.command));
    on<DeskLevelChanged>(
      (event, _) => _feed.setLevel(event.channel, event.level),
    );
    on<DeskMuteChanged>(
      (event, _) => _feed.setMuted(event.channel, muted: event.muted),
    );
    on<DeskAppsWatched>(
      (event, _) => _feed.watchApps(watching: event.watching),
    );
    on<DeskStreamCommanded>((event, _) => _feed.streamCommand(event.command));
  }

  /// A little more than the minute the graphs show, so that their left edge
  /// stays covered while they slide.
  static const Duration _historyLength = Duration(seconds: 66);

  /// A PC that keeps sending new apps must not fill the phone's memory.
  static const int _maxIcons = 200;

  final DeskFeed _feed;

  Future<void> _onStarted(DeskStarted event, Emitter<DeskState> emit) async {
    emit(const DeskState.loading());
    // Listen before starting, so that no news can be missed.
    final following = emit.forEach(
      _feed.updates,
      onData: (update) {
        final state = this.state;
        final desk = state is DeskSuccess ? state.desk : null;
        // Losing a connection that never showed anything changes nothing.
        if (desk == null &&
            update == const ConnectionUpdate(connected: false)) {
          return state;
        }
        return DeskState.success(
          desk: _apply(desk ?? const DeskModel(), update),
        );
      },
      onError: (error, _) => DeskState.error(
        error: ErrorHandler.formatError(
          error,
          customMessage: "Docket couldn't read this PC. Restart Docket.",
        ),
      ),
    );
    _feed.start();
    await following;
  }

  DeskModel _apply(DeskModel desk, DeskUpdate update) {
    switch (update) {
      case SongUpdate(:final song):
        // A PC that restarted counts its songs from the start again.
        final sameSong =
            song != null &&
            song.id == desk.song?.id &&
            song.title == desk.song?.title;
        return sameSong
            ? desk.copyWith(song: song)
            : desk.copyWith(
                song: song,
                cover: null,
                playback: null,
                lyrics: null,
              );
      case CoverUpdate(:final songId, :final cover):
        return songId == desk.song?.id ? desk.copyWith(cover: cover) : desk;
      case PlaybackUpdate(:final playback):
        return playback.songId == desk.song?.id
            ? desk.copyWith(playback: playback)
            : desk;
      case LyricsUpdate(:final songId, :final lyrics):
        return songId == desk.song?.id ? desk.copyWith(lyrics: lyrics) : desk;
      case ResourcesUpdate(:final resources):
        final now = appClock();
        return desk.copyWith(
          history: [
            for (final reading in desk.history)
              if (now - reading.at <= _historyLength) reading,
            ReadingModel(at: now, resources: resources),
          ],
        );
      case VolumeUpdate(:final volume):
        return desk.copyWith(volume: volume);
      case StreamUpdate(:final stream):
        return desk.copyWith(stream: stream);
      case AppsUpdate(:final apps):
        return desk.copyWith(apps: apps);
      case AppIconUpdate(:final app, :final icon):
        if (desk.icons.length >= _maxIcons && !desk.icons.containsKey(app)) {
          return desk;
        }
        return desk.copyWith(icons: {...desk.icons, app: icon});
      case ConnectionUpdate(connected: true):
        // A PC that restarted numbers its apps from the start again.
        return desk.copyWith(
          connected: true,
          history: const [],
          apps: const [],
          icons: const {},
        );
      case ConnectionUpdate():
        // The song may go on over there, but nobody here can know.
        final playback = desk.playback;
        return desk.copyWith(
          connected: false,
          // Nothing can be changed from here, so the mixer goes away.
          volume: null,
          playback: playback?.copyWith(
            playing: false,
            positionMs: positionAt(playback),
          ),
        );
    }
  }

  @override
  Future<void> close() async {
    await _feed.stop();
    return super.close();
  }
}
