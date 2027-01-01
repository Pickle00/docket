import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/lrclib_client.dart';
import 'package:docket/core/storage/lyrics_cache.dart';
import 'package:docket/core/utils/lyrics_utils.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/song_model/song_model.dart';

/// Finds the lyrics of a song and remembers them.
class LyricsRepo {
  LyricsRepo({required LrclibClient client, required LyricsCache cache})
    : _client = client,
      _cache = cache;

  /// Another recording of the same song has other timing.
  static const int _maxDifferenceSeconds = 3;

  final LrclibClient _client;
  final LyricsCache _cache;

  /// Throws a [NetworkException] when the lookup itself did not work.
  Future<LyricsModel> find(SongModel song) async {
    final seconds = (song.durationMs / 1000).round();
    final key = [song.title, song.artist, song.album, seconds].join('\n');
    final saved = await _cache.read(key);
    if (saved != null) return saved;
    try {
      final lyrics = await _lookUp(song, seconds);
      await _cache.write(key, lyrics);
      return lyrics;
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException(e.runtimeType.toString());
    }
  }

  Future<LyricsModel> _lookUp(SongModel song, int seconds) async {
    final title = cleanTitle(song.title);
    final artist = mainArtist(song.artist);
    var entry = await _client.get(
      title: song.title,
      artist: song.artist,
      album: song.album,
      seconds: seconds,
    );
    if (entry == null && (title != song.title || artist != song.artist)) {
      entry = await _client.get(
        title: title,
        artist: artist,
        album: song.album,
        seconds: seconds,
      );
    }
    if (entry != null) {
      final lyrics = _lyricsOf(entry);
      if (lyrics.kind == LyricsKind.synced || entry['instrumental'] == true) {
        return lyrics;
      }
    }
    // Another entry may have timing, or any text at all.
    final found = [
      if (entry != null) _lyricsOf(entry),
      for (final other in await _client.search(title: title, artist: artist))
        if (_isSame(other, song, seconds)) _lyricsOf(other),
    ];
    return found
            .where((lyrics) => lyrics.kind == LyricsKind.synced)
            .firstOrNull ??
        found.where((lyrics) => lyrics.kind == LyricsKind.plain).firstOrNull ??
        const LyricsModel(kind: LyricsKind.none);
  }

  /// No lyrics are better than those of another song.
  bool _isSame(Map<String, dynamic> entry, SongModel song, int seconds) {
    final length = entry['duration'];
    return length is num &&
        (length - seconds).abs() <= _maxDifferenceSeconds &&
        isSameTitle(entry['trackName'] as String? ?? '', song.title) &&
        isSameArtist(entry['artistName'] as String? ?? '', song.artist);
  }

  LyricsModel _lyricsOf(Map<String, dynamic> entry) {
    if (entry['syncedLyrics'] case final String synced) {
      final lyrics = parseSyncedLyrics(synced);
      if (lyrics.kind == LyricsKind.synced) return lyrics;
    }
    if (entry['plainLyrics'] case final String plain) {
      return parsePlainLyrics(plain);
    }
    return const LyricsModel(kind: LyricsKind.none);
  }
}
