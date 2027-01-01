// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'obs_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ObsSettingsModel _$ObsSettingsModelFromJson(Map<String, dynamic> json) =>
    _ObsSettingsModel(
      password: json['password'] as String?,
      scenes:
          (json['scenes'] as List<dynamic>?)
              ?.map((e) => ScenePrefModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ScenePrefModel>[],
      sources: (json['sources'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      timerEverywhere: json['timerEverywhere'] as bool? ?? true,
    );

Map<String, dynamic> _$ObsSettingsModelToJson(_ObsSettingsModel instance) =>
    <String, dynamic>{
      'password': instance.password,
      'scenes': instance.scenes,
      'sources': instance.sources,
      'timerEverywhere': instance.timerEverywhere,
    };

_ScenePrefModel _$ScenePrefModelFromJson(Map<String, dynamic> json) =>
    _ScenePrefModel(
      key: json['key'] as String,
      name: json['name'] as String?,
      icon: $enumDecode(
        _$SceneIconEnumMap,
        json['icon'],
        unknownValue: SceneIcon.star,
      ),
      color: (json['color'] as num).toInt(),
      shown: json['shown'] as bool? ?? true,
    );

Map<String, dynamic> _$ScenePrefModelToJson(_ScenePrefModel instance) =>
    <String, dynamic>{
      'key': instance.key,
      'name': instance.name,
      'icon': _$SceneIconEnumMap[instance.icon]!,
      'color': instance.color,
      'shown': instance.shown,
    };

const _$SceneIconEnumMap = {
  SceneIcon.gamepad: 'gamepad',
  SceneIcon.chat: 'chat',
  SceneIcon.cup: 'cup',
  SceneIcon.hourglass: 'hourglass',
  SceneIcon.image: 'image',
  SceneIcon.music: 'music',
  SceneIcon.camera: 'camera',
  SceneIcon.mic: 'mic',
  SceneIcon.monitor: 'monitor',
  SceneIcon.star: 'star',
  SceneIcon.heart: 'heart',
  SceneIcon.headphones: 'headphones',
};
