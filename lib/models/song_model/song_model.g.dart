// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SongModel _$SongModelFromJson(Map<String, dynamic> json) => _SongModel(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  artist: json['artist'] as String,
  album: json['album'] as String,
  durationMs: (json['durationMs'] as num).toInt(),
  source: $enumDecode(
    _$MusicSourceEnumMap,
    json['source'],
    unknownValue: MusicSource.spotify,
  ),
);

Map<String, dynamic> _$SongModelToJson(_SongModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'artist': instance.artist,
      'album': instance.album,
      'durationMs': instance.durationMs,
      'source': _$MusicSourceEnumMap[instance.source]!,
    };

const _$MusicSourceEnumMap = {
  MusicSource.spotify: 'spotify',
  MusicSource.youtubeMusic: 'youtubeMusic',
};

_PlaybackModel _$PlaybackModelFromJson(Map<String, dynamic> json) =>
    _PlaybackModel(
      songId: (json['songId'] as num).toInt(),
      positionMs: (json['positionMs'] as num).toInt(),
      playing: json['playing'] as bool,
    );

Map<String, dynamic> _$PlaybackModelToJson(_PlaybackModel instance) =>
    <String, dynamic>{
      'songId': instance.songId,
      'positionMs': instance.positionMs,
      'playing': instance.playing,
    };
