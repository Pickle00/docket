import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:docket/core/network/extension_protocol.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/song_model/song_model.dart';

const int _maxText = 300;
const int _maxSongMs = 24 * 60 * 60 * 1000;

typedef YoutubeCover = ({String title, String artist, Uint8List bytes});

Map<String, dynamic>? readExtensionMessage(String text) {
  try {
    final message = jsonDecode(text);
    return message is Map<String, dynamic> ? message : null;
  } on FormatException {
    return null;
  }
}

/// The song in a `state` message, or null for nothing and for nonsense.
PlayerModel? youtubeSong(Object? song, YoutubeCover? cover) {
  if (song is! Map<String, dynamic>) return null;
  final title = _text(song['title']);
  if (title.isEmpty) return null;
  final duration = _time(song['durationMs']);
  return withCover(
    PlayerModel(
      source: MusicSource.youtubeMusic,
      title: title,
      artist: _text(song['artist']),
      album: _text(song['album']),
      durationMs: duration,
      positionMs: min(_time(song['positionMs']), duration),
      playing: song['playing'] == true,
      at: appClock(),
    ),
    cover,
  );
}

/// The cover arrives by itself, and only belongs to the song it names.
PlayerModel withCover(PlayerModel song, YoutubeCover? cover) => song.copyWith(
  cover:
      cover != null && cover.title == song.title && cover.artist == song.artist
      ? cover.bytes
      : null,
);

YoutubeCover? youtubeCover(Map<String, dynamic> message) {
  final data = message['data'];
  if (data is! String) return null;
  try {
    final bytes = base64.decode(data);
    if (bytes.length > ExtensionProtocol.maxCoverBytes) return null;
    return (
      title: _text(message['title']),
      artist: _text(message['artist']),
      bytes: bytes,
    );
  } on FormatException {
    return null;
  }
}

String _text(Object? value) => value is! String
    ? ''
    : String.fromCharCodes(value.runes.take(_maxText)).trim();

int _time(Object? value) =>
    value is num && value.isFinite ? value.toInt().clamp(0, _maxSongMs) : 0;
