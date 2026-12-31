// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LinkMessageModel _$LinkMessageModelFromJson(Map<String, dynamic> json) =>
    _LinkMessageModel(
      v: (json['v'] as num).toInt(),
      type: json['type'] as String,
      data: json['data'] as Map<String, dynamic>? ?? const <String, dynamic>{},
    );

Map<String, dynamic> _$LinkMessageModelToJson(_LinkMessageModel instance) =>
    <String, dynamic>{
      'v': instance.v,
      'type': instance.type,
      'data': instance.data,
    };

_HelloModel _$HelloModelFromJson(Map<String, dynamic> json) => _HelloModel(
  phoneId: json['phoneId'] as String,
  nonce: json['nonce'] as String,
  visible: json['visible'] as bool,
  name: json['name'] as String?,
);

Map<String, dynamic> _$HelloModelToJson(_HelloModel instance) =>
    <String, dynamic>{
      'phoneId': instance.phoneId,
      'nonce': instance.nonce,
      'visible': instance.visible,
      'name': instance.name,
    };

_AuthModel _$AuthModelFromJson(Map<String, dynamic> json) => _AuthModel(
  pcId: json['pcId'] as String,
  signature: json['signature'] as String,
);

Map<String, dynamic> _$AuthModelToJson(_AuthModel instance) =>
    <String, dynamic>{'pcId': instance.pcId, 'signature': instance.signature};

_PairRequestModel _$PairRequestModelFromJson(Map<String, dynamic> json) =>
    _PairRequestModel(
      pcId: json['pcId'] as String,
      name: json['name'] as String,
      publicKey: json['publicKey'] as String,
      commitment: json['commitment'] as String,
    );

Map<String, dynamic> _$PairRequestModelToJson(_PairRequestModel instance) =>
    <String, dynamic>{
      'pcId': instance.pcId,
      'name': instance.name,
      'publicKey': instance.publicKey,
      'commitment': instance.commitment,
    };

_NonceModel _$NonceModelFromJson(Map<String, dynamic> json) =>
    _NonceModel(nonce: json['nonce'] as String);

Map<String, dynamic> _$NonceModelToJson(_NonceModel instance) =>
    <String, dynamic>{'nonce': instance.nonce};

_AcceptedModel _$AcceptedModelFromJson(Map<String, dynamic> json) =>
    _AcceptedModel(name: json['name'] as String);

Map<String, dynamic> _$AcceptedModelToJson(_AcceptedModel instance) =>
    <String, dynamic>{'name': instance.name};

_RefusedModel _$RefusedModelFromJson(Map<String, dynamic> json) =>
    _RefusedModel(
      reason: $enumDecode(
        _$RefusalReasonEnumMap,
        json['reason'],
        unknownValue: RefusalReason.unknown,
      ),
    );

Map<String, dynamic> _$RefusedModelToJson(_RefusedModel instance) =>
    <String, dynamic>{'reason': _$RefusalReasonEnumMap[instance.reason]!};

const _$RefusalReasonEnumMap = {
  RefusalReason.notPaired: 'not_paired',
  RefusalReason.notVisible: 'not_visible',
  RefusalReason.busy: 'busy',
  RefusalReason.pairingFailed: 'pairing_failed',
  RefusalReason.version: 'version',
  RefusalReason.unknown: 'unknown',
};
