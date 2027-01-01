import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_message_model.freezed.dart';
part 'link_message_model.g.dart';

/// The envelope around every text message.
@freezed
abstract class LinkMessageModel with _$LinkMessageModel {
  const factory LinkMessageModel({
    required int v,
    required String type,
    @Default(<String, dynamic>{}) Map<String, dynamic> data,
  }) = _LinkMessageModel;

  factory LinkMessageModel.fromJson(Map<String, dynamic> json) =>
      _$LinkMessageModelFromJson(json);
}

/// First message, from the phone. The name is left out while it is not visible.
@freezed
abstract class HelloModel with _$HelloModel {
  const factory HelloModel({
    required String phoneId,
    required String nonce,
    required bool visible,
    String? name,
  }) = _HelloModel;

  factory HelloModel.fromJson(Map<String, dynamic> json) =>
      _$HelloModelFromJson(json);
}

@freezed
abstract class AuthModel with _$AuthModel {
  const factory AuthModel({required String pcId, required String signature}) =
      _AuthModel;

  factory AuthModel.fromJson(Map<String, dynamic> json) =>
      _$AuthModelFromJson(json);
}

@freezed
abstract class PairRequestModel with _$PairRequestModel {
  const factory PairRequestModel({
    required String pcId,
    required String name,
    required String publicKey,
    required String commitment,
  }) = _PairRequestModel;

  factory PairRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PairRequestModelFromJson(json);
}

@freezed
abstract class NonceModel with _$NonceModel {
  const factory NonceModel({required String nonce}) = _NonceModel;

  factory NonceModel.fromJson(Map<String, dynamic> json) =>
      _$NonceModelFromJson(json);
}

/// Sent by the phone once the PC may use the link.
@freezed
abstract class AcceptedModel with _$AcceptedModel {
  const factory AcceptedModel({required String name}) = _AcceptedModel;

  factory AcceptedModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptedModelFromJson(json);
}

enum RefusalReason {
  @JsonValue('not_paired')
  notPaired,
  @JsonValue('not_visible')
  notVisible,
  @JsonValue('busy')
  busy,
  @JsonValue('pairing_failed')
  pairingFailed,
  @JsonValue('version')
  version,
  @JsonValue('unknown')
  unknown,
}

@freezed
abstract class RefusedModel with _$RefusedModel {
  const factory RefusedModel({
    @JsonKey(unknownEnumValue: RefusalReason.unknown)
    required RefusalReason reason,
  }) = _RefusedModel;

  factory RefusedModel.fromJson(Map<String, dynamic> json) =>
      _$RefusedModelFromJson(json);
}
