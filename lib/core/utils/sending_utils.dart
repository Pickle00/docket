import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/song_model/song_model.dart';

/// Readings further apart than this come from a PC on battery.
const Duration _slowGap = Duration(seconds: 3);

String sourceName(MusicSource source) => switch (source) {
  MusicSource.spotify => 'Spotify',
  MusicSource.youtubeMusic => 'YouTube Music',
};

String lyricsFound(LyricsModel? lyrics) => switch (lyrics?.kind) {
  null => 'Looking for lyrics',
  LyricsKind.synced => 'Synced lyrics found',
  LyricsKind.plain => 'Lyrics without timing found',
  LyricsKind.none => 'No lyrics found',
};

String sendingRate(List<ReadingModel> history) {
  if (history.isEmpty) return 'Reading this PC';
  final slow =
      history.length > 1 &&
      history.last.at - history[history.length - 2].at > _slowGap;
  return slow ? 'Sent every 5 seconds' : 'Sent every second';
}

/// The first thing this PC cannot tell, which the phone shows as a dash.
String missingReading(ResourcesModel? pc) {
  if (pc == null) return '';
  final name = [
    if (pc.cpu.tempC == null) 'CPU temperature',
    if (pc.cpu.powerW == null) 'CPU power',
    if (pc.gpu == null) 'graphics card',
    if (pc.disk.tempC == null) 'drive temperature',
    if (pc.network.pingMs == null) 'ping',
  ].firstOrNull;
  return name == null ? 'Every reading works' : 'No $name reading';
}
