// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhoneIdentityModel _$PhoneIdentityModelFromJson(Map<String, dynamic> json) =>
    _PhoneIdentityModel(
      id: json['id'] as String,
      name: json['name'] as String,
      certificatePem: json['certificatePem'] as String,
      privateKeyPem: json['privateKeyPem'] as String,
    );

Map<String, dynamic> _$PhoneIdentityModelToJson(_PhoneIdentityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'certificatePem': instance.certificatePem,
      'privateKeyPem': instance.privateKeyPem,
    };

_PcIdentityModel _$PcIdentityModelFromJson(Map<String, dynamic> json) =>
    _PcIdentityModel(
      id: json['id'] as String,
      name: json['name'] as String,
      keySeed: json['keySeed'] as String,
    );

Map<String, dynamic> _$PcIdentityModelToJson(_PcIdentityModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'keySeed': instance.keySeed,
    };

_PairedPcModel _$PairedPcModelFromJson(Map<String, dynamic> json) =>
    _PairedPcModel(
      id: json['id'] as String,
      name: json['name'] as String,
      publicKey: json['publicKey'] as String,
    );

Map<String, dynamic> _$PairedPcModelToJson(_PairedPcModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'publicKey': instance.publicKey,
    };

_PairedPhoneModel _$PairedPhoneModelFromJson(Map<String, dynamic> json) =>
    _PairedPhoneModel(
      id: json['id'] as String,
      name: json['name'] as String,
      fingerprint: json['fingerprint'] as String,
      host: json['host'] as String,
      port: (json['port'] as num).toInt(),
      autoConnect: json['autoConnect'] as bool,
      lastConnected: DateTime.parse(json['lastConnected'] as String),
    );

Map<String, dynamic> _$PairedPhoneModelToJson(_PairedPhoneModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'fingerprint': instance.fingerprint,
      'host': instance.host,
      'port': instance.port,
      'autoConnect': instance.autoConnect,
      'lastConnected': instance.lastConnected.toIso8601String(),
    };

_DiscoveredPhoneModel _$DiscoveredPhoneModelFromJson(
  Map<String, dynamic> json,
) => _DiscoveredPhoneModel(
  id: json['id'] as String,
  host: json['host'] as String,
  port: (json['port'] as num).toInt(),
  name: json['name'] as String?,
);

Map<String, dynamic> _$DiscoveredPhoneModelToJson(
  _DiscoveredPhoneModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'host': instance.host,
  'port': instance.port,
  'name': instance.name,
};
