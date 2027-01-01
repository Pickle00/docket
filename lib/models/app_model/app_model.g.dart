// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUsageModel _$AppUsageModelFromJson(Map<String, dynamic> json) =>
    _AppUsageModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      cpu: (json['cpu'] as num).toDouble(),
      memoryGb: (json['memoryGb'] as num).toDouble(),
    );

Map<String, dynamic> _$AppUsageModelToJson(_AppUsageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'cpu': instance.cpu,
      'memoryGb': instance.memoryGb,
    };
