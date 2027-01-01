import 'dart:async';

import 'package:docket/core/services/music_player.dart';
import 'package:docket/models/song_model/song_model.dart';

/// Picks the player to show: the one that started playing most recently.
class NowPlayingService {
  NowPlayingService({required List<MusicPlayer> players}) : _players = players;

  final List<MusicPlayer> _players;

  final List<StreamSubscription<void>> _reading = [];
  final Map<MusicPlayer, PlayerModel> _songs = {};
  MusicPlayer? _chosen;

  /// Follows the players while somebody listens.
  late final Stream<PlayerModel?> song = _controller.stream;
  late final StreamController<PlayerModel?> _controller =
      StreamController.broadcast(onListen: _start, onCancel: _stop);

  Future<void> control(MusicCommand command) async => _chosen?.control(command);

  void _start() {
    for (final player in _players) {
      _reading.add(player.watch().listen((song) => _onSong(player, song)));
    }
  }

  Future<void> _stop() async {
    final reading = [..._reading];
    _reading.clear();
    _songs.clear();
    _chosen = null;
    for (final subscription in reading) {
      await subscription.cancel();
    }
  }

  void _onSong(MusicPlayer player, PlayerModel? song) {
    final wasPlaying = _songs[player]?.playing ?? false;
    if (song == null) {
      _songs.remove(player);
    } else {
      _songs[player] = song;
    }
    final before = _chosen;
    final startedNow = song != null && song.playing && !wasPlaying;
    if (startedNow || !_songs.containsKey(before)) {
      _chosen = startedNow ? player : _next();
    } else if (!_songs[before]!.playing) {
      // The shown player is paused. Another one may still be playing.
      _chosen =
          _songs.keys.where((p) => _songs[p]!.playing).firstOrNull ?? before;
    }
    // News from a player that is not shown is not news.
    if (player == _chosen || before != _chosen) {
      _controller.add(_songs[_chosen]);
    }
  }

  MusicPlayer? _next() =>
      _songs.keys.where((player) => _songs[player]!.playing).firstOrNull ??
      _songs.keys.firstOrNull;
}
