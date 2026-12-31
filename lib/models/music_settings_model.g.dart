// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'music_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MusicSettingsModel _$MusicSettingsModelFromJson(Map<String, dynamic> json) =>
    _MusicSettingsModel(
      spotify: json['spotify'] as bool? ?? true,
      youtubeKey: json['youtubeKey'] as String?,
    );

Map<String, dynamic> _$MusicSettingsModelToJson(_MusicSettingsModel instance) =>
    <String, dynamic>{
      'spotify': instance.spotify,
      'youtubeKey': instance.youtubeKey,
    };
