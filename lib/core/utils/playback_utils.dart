import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/song_model/song_model.dart';

/// Where the song is now. Between two messages it moves on by itself.
int positionAt(PlaybackModel playback, {int? durationMs}) {
  final position = playback.playing
      ? playback.positionMs + (appClock() - playback.at).inMilliseconds
      : playback.positionMs;
  return durationMs == null || durationMs == 0
      ? position
      : position.clamp(0, durationMs);
}

/// "4:27", or "1:02:09" for long recordings.
String formatSongTime(int milliseconds) {
  final time = Duration(milliseconds: milliseconds);
  final minutes = time.inMinutes.remainder(60);
  final seconds = '${time.inSeconds.remainder(60)}'.padLeft(2, '0');
  return time.inHours > 0
      ? '${time.inHours}:${'$minutes'.padLeft(2, '0')}:$seconds'
      : '$minutes:$seconds';
}

/// Everything the song's cards and pages read.
Object songParts(DeskModel desk) =>
    (desk.song, desk.cover, desk.playback, desk.lyrics);
