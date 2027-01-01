import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_model.freezed.dart';
part 'device_model.g.dart';

/// What the phone keeps about itself, in secure storage.
@freezed
abstract class PhoneIdentityModel with _$PhoneIdentityModel {
  const factory PhoneIdentityModel({
    required String id,
    required String name,
    required String certificatePem,
    required String privateKeyPem,
  }) = _PhoneIdentityModel;

  factory PhoneIdentityModel.fromJson(Map<String, dynamic> json) =>
      _$PhoneIdentityModelFromJson(json);
}

/// What the PC keeps about itself, in secure storage.
@freezed
abstract class PcIdentityModel with _$PcIdentityModel {
  const factory PcIdentityModel({
    required String id,
    required String name,
    required String keySeed,
  }) = _PcIdentityModel;

  factory PcIdentityModel.fromJson(Map<String, dynamic> json) =>
      _$PcIdentityModelFromJson(json);
}

/// A PC this phone has paired with.
@freezed
abstract class PairedPcModel with _$PairedPcModel {
  const factory PairedPcModel({
    required String id,
    required String name,
    required String publicKey,
  }) = _PairedPcModel;

  factory PairedPcModel.fromJson(Map<String, dynamic> json) =>
      _$PairedPcModelFromJson(json);
}

/// A phone this PC has paired with.
@freezed
abstract class PairedPhoneModel with _$PairedPhoneModel {
  const factory PairedPhoneModel({
    required String id,
    required String name,
    required String fingerprint,
    required String host,
    required int port,
    required bool autoConnect,
    required DateTime lastConnected,
  }) = _PairedPhoneModel;

  factory PairedPhoneModel.fromJson(Map<String, dynamic> json) =>
      _$PairedPhoneModelFromJson(json);
}

/// A phone heard on the network. Only visible phones share a name.
@freezed
abstract class DiscoveredPhoneModel with _$DiscoveredPhoneModel {
  const factory DiscoveredPhoneModel({
    required String id,
    required String host,
    required int port,
    String? name,
  }) = _DiscoveredPhoneModel;

  factory DiscoveredPhoneModel.fromJson(Map<String, dynamic> json) =>
      _$DiscoveredPhoneModelFromJson(json);
}
