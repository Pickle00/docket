// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'display_settings_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisplaySettingsModel _$DisplaySettingsModelFromJson(
  Map<String, dynamic> json,
) => _DisplaySettingsModel(
  night:
      $enumDecodeNullable(_$NightModeEnumMap, json['night']) ?? NightMode.off,
  nightFrom: (json['nightFrom'] as num?)?.toInt() ?? 1320,
  nightTo: (json['nightTo'] as num?)?.toInt() ?? 420,
);

Map<String, dynamic> _$DisplaySettingsModelToJson(
  _DisplaySettingsModel instance,
) => <String, dynamic>{
  'night': _$NightModeEnumMap[instance.night]!,
  'nightFrom': instance.nightFrom,
  'nightTo': instance.nightTo,
};

const _$NightModeEnumMap = {
  NightMode.off: 'off',
  NightMode.on: 'on',
  NightMode.scheduled: 'scheduled',
};
