// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stream_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StreamModel _$StreamModelFromJson(Map<String, dynamic> json) => _StreamModel(
  phase: $enumDecode(
    _$StreamPhaseEnumMap,
    json['phase'],
    unknownValue: StreamPhase.closed,
  ),
  live: json['live'] as bool? ?? false,
  liveMs: (json['liveMs'] as num?)?.toInt() ?? 0,
  recording: json['recording'] as bool? ?? false,
  recordingMs: (json['recordingMs'] as num?)?.toInt() ?? 0,
  clips: json['clips'] as bool? ?? false,
  clipsSaved: (json['clipsSaved'] as num?)?.toInt() ?? 0,
  kbps: (json['kbps'] as num?)?.toInt(),
  dropped: (json['dropped'] as num?)?.toDouble(),
  scenes:
      (json['scenes'] as List<dynamic>?)
          ?.map((e) => StreamSceneModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StreamSceneModel>[],
  sources:
      (json['sources'] as List<dynamic>?)
          ?.map((e) => StreamSourceModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <StreamSourceModel>[],
  microphone: json['microphone'] == null
      ? null
      : VolumeChannelModel.fromJson(json['microphone'] as Map<String, dynamic>),
  audio:
      (json['audio'] as List<dynamic>?)
          ?.map((e) => VolumeChannelModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VolumeChannelModel>[],
  timerEverywhere: json['timerEverywhere'] as bool? ?? true,
);

Map<String, dynamic> _$StreamModelToJson(_StreamModel instance) =>
    <String, dynamic>{
      'phase': _$StreamPhaseEnumMap[instance.phase]!,
      'live': instance.live,
      'liveMs': instance.liveMs,
      'recording': instance.recording,
      'recordingMs': instance.recordingMs,
      'clips': instance.clips,
      'clipsSaved': instance.clipsSaved,
      'kbps': instance.kbps,
      'dropped': instance.dropped,
      'scenes': instance.scenes,
      'sources': instance.sources,
      'microphone': instance.microphone,
      'audio': instance.audio,
      'timerEverywhere': instance.timerEverywhere,
    };

const _$StreamPhaseEnumMap = {
  StreamPhase.closed: 'closed',
  StreamPhase.refused: 'refused',
  StreamPhase.ready: 'ready',
};

_StreamSceneModel _$StreamSceneModelFromJson(Map<String, dynamic> json) =>
    _StreamSceneModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      icon: $enumDecode(
        _$SceneIconEnumMap,
        json['icon'],
        unknownValue: SceneIcon.star,
      ),
      color: (json['color'] as num).toInt(),
      active: json['active'] as bool,
    );

Map<String, dynamic> _$StreamSceneModelToJson(_StreamSceneModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': _$SceneIconEnumMap[instance.icon]!,
      'color': instance.color,
      'active': instance.active,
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

_StreamSourceModel _$StreamSourceModelFromJson(Map<String, dynamic> json) =>
    _StreamSourceModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      icon: $enumDecode(
        _$SceneIconEnumMap,
        json['icon'],
        unknownValue: SceneIcon.star,
      ),
      color: (json['color'] as num).toInt(),
      on: json['on'] as bool,
    );

Map<String, dynamic> _$StreamSourceModelToJson(_StreamSourceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'icon': _$SceneIconEnumMap[instance.icon]!,
      'color': instance.color,
      'on': instance.on,
    };
