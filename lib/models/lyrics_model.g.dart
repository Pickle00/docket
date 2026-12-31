// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lyrics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LyricsModel _$LyricsModelFromJson(Map<String, dynamic> json) => _LyricsModel(
  kind: $enumDecode(_$LyricsKindEnumMap, json['kind']),
  lines:
      (json['lines'] as List<dynamic>?)
          ?.map((e) => LyricLineModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LyricLineModel>[],
);

Map<String, dynamic> _$LyricsModelToJson(_LyricsModel instance) =>
    <String, dynamic>{
      'kind': _$LyricsKindEnumMap[instance.kind]!,
      'lines': instance.lines,
    };

const _$LyricsKindEnumMap = {
  LyricsKind.synced: 'synced',
  LyricsKind.plain: 'plain',
  LyricsKind.none: 'none',
};

_LyricLineModel _$LyricLineModelFromJson(Map<String, dynamic> json) =>
    _LyricLineModel(
      text: json['text'] as String,
      timeMs: (json['timeMs'] as num?)?.toInt(),
    );

Map<String, dynamic> _$LyricLineModelToJson(_LyricLineModel instance) =>
    <String, dynamic>{'text': instance.text, 'timeMs': instance.timeMs};
