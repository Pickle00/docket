import 'package:docket/core/services/music_player.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:flutter/services.dart';

/// The Spotify desktop app, through the media controls of Windows. Read in
/// windows/runner/readers/spotify_reader.cpp.
class SpotifyService implements MusicPlayer {
  static const EventChannel _songs = EventChannel('docket/spotify');
  static const MethodChannel _control = MethodChannel('docket/spotify_control');

  @override
  Stream<PlayerModel?> watch() {
    Uint8List? cover;
    return _songs.receiveBroadcastStream().map((event) {
      final reading = event as Map<Object?, Object?>;
      // Only included when it differs from the one before.
      if (reading['cover'] case final Uint8List changed) {
        cover = changed.isEmpty ? null : changed;
      }
      final title = reading['title']! as String;
      if (title.isEmpty) return null;
      return PlayerModel(
        source: MusicSource.spotify,
        title: title,
        artist: reading['artist']! as String,
        album: reading['album']! as String,
        durationMs: reading['durationMs']! as int,
        positionMs: reading['positionMs']! as int,
        playing: reading['playing']! as bool,
        at: appClock(),
        cover: cover,
      );
    });
  }

  @override
  Future<void> control(MusicCommand command) =>
      _control.invokeMethod(command.name);
}
