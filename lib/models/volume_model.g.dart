// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'volume_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VolumeModel _$VolumeModelFromJson(Map<String, dynamic> json) => _VolumeModel(
  master: VolumeChannelModel.fromJson(json['master'] as Map<String, dynamic>),
  microphone: json['microphone'] == null
      ? null
      : VolumeChannelModel.fromJson(json['microphone'] as Map<String, dynamic>),
  apps:
      (json['apps'] as List<dynamic>?)
          ?.map((e) => VolumeChannelModel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <VolumeChannelModel>[],
);

Map<String, dynamic> _$VolumeModelToJson(_VolumeModel instance) =>
    <String, dynamic>{
      'master': instance.master,
      'microphone': instance.microphone,
      'apps': instance.apps,
    };

_VolumeChannelModel _$VolumeChannelModelFromJson(Map<String, dynamic> json) =>
    _VolumeChannelModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      muted: json['muted'] as bool,
    );

Map<String, dynamic> _$VolumeChannelModelToJson(_VolumeChannelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'level': instance.level,
      'muted': instance.muted,
    };
