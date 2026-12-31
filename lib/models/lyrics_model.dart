import 'package:freezed_annotation/freezed_annotation.dart';

part 'lyrics_model.freezed.dart';
part 'lyrics_model.g.dart';

enum LyricsKind { synced, plain, none }

@freezed
abstract class LyricsModel with _$LyricsModel {
  const factory LyricsModel({
    required LyricsKind kind,
    @Default(<LyricLineModel>[]) List<LyricLineModel> lines,
  }) = _LyricsModel;

  factory LyricsModel.fromJson(Map<String, dynamic> json) =>
      _$LyricsModelFromJson(json);
}

/// The time is null in lyrics that are not synced.
@freezed
abstract class LyricLineModel with _$LyricLineModel {
  const factory LyricLineModel({required String text, int? timeMs}) =
      _LyricLineModel;

  factory LyricLineModel.fromJson(Map<String, dynamic> json) =>
      _$LyricLineModelFromJson(json);
}
