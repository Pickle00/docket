import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'song_model.freezed.dart';
part 'song_model.g.dart';

enum MusicSource { spotify, youtubeMusic }

/// The only things the phone may ask the PC to do.
enum MusicCommand { previous, playPause, next }

@freezed
abstract class SongModel with _$SongModel {
  const factory SongModel({
    /// Goes up with every song, so late messages about an old one are noticed.
    required int id,
    required String title,
    required String artist,
    required String album,
    required int durationMs,
    @JsonKey(unknownEnumValue: MusicSource.spotify) required MusicSource source,
  }) = _SongModel;

  factory SongModel.fromJson(Map<String, dynamic> json) =>
      _$SongModelFromJson(json);
}

/// A JPEG and the main color in it, as 0xRRGGBB.
@freezed
abstract class CoverModel with _$CoverModel {
  const factory CoverModel({
    required int songId,
    required Uint8List jpeg,
    required int color,
  }) = _CoverModel;
}

/// Where a song was at a moment on this device's own clock.
@freezed
abstract class PlaybackModel with _$PlaybackModel {
  const factory PlaybackModel({
    required int songId,
    required int positionMs,
    required bool playing,
    @JsonKey(includeFromJson: false, includeToJson: false)
    @Default(Duration.zero)
    Duration at,
  }) = _PlaybackModel;

  factory PlaybackModel.fromJson(Map<String, dynamic> json) =>
      _$PlaybackModelFromJson(json);
}

/// What one player on the PC reports. [cover] is the picture file it gave.
@freezed
abstract class PlayerModel with _$PlayerModel {
  const factory PlayerModel({
    required MusicSource source,
    required String title,
    required String artist,
    required String album,
    required int durationMs,
    required int positionMs,
    required bool playing,
    required Duration at,
    Uint8List? cover,
  }) = _PlayerModel;
}
