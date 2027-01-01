import 'dart:async';

import 'package:docket/core/services/music_player.dart';
import 'package:docket/models/song_model/song_model.dart';

/// A player that is only read while the user wants it to be.
class SwitchedPlayer implements MusicPlayer {
  SwitchedPlayer({required MusicPlayer player, required Stream<bool> enabled})
    : _player = player,
      _enabled = enabled;

  final MusicPlayer _player;

  /// Each listener gets the choice now, and again after every change.
  final Stream<bool> _enabled;

  @override
  Future<void> control(MusicCommand command) => _player.control(command);

  @override
  Stream<PlayerModel?> watch() => Stream.multi((listener) {
    StreamSubscription<PlayerModel?>? reading;
    Future<void> stop() async {
      final before = reading;
      reading = null;
      await before?.cancel();
    }

    // Reading is better than silence when the setting cannot be loaded.
    void follow(bool enabled) {
      if (!enabled) {
        unawaited(stop());
        listener.add(null);
      } else {
        reading ??= _player.watch().listen(
          listener.add,
          onError: listener.addError,
        );
      }
    }

    final choice = _enabled.distinct().listen(
      follow,
      onError: (_) => follow(true),
    );
    listener.onCancel = () async {
      await choice.cancel();
      await stop();
    };
  });
}
