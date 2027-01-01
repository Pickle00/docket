import 'package:docket/models/device_model/device_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'link_status_model.freezed.dart';

enum PhoneLinkPhase { waiting, comparing, connected }

/// Everything the phone's screens need to know about the link.
@freezed
abstract class PhoneLinkStatusModel with _$PhoneLinkStatusModel {
  const factory PhoneLinkStatusModel({
    required String phoneName,
    required PhoneLinkPhase phase,
    required bool visible,
    required List<String> addresses,
    required List<PairedPcModel> pairedPcs,
    String? pcId,
    String? pcName,
    String? code,
    @Default(false) bool confirmedHere,
  }) = _PhoneLinkStatusModel;
}

enum DesktopLinkPhase {
  finding,
  connecting,
  comparing,
  connected,
  reconnecting,
  identityChanged,
}

enum DesktopLinkProblem {
  unreachable,
  notVisible,
  busy,
  pairingFailed,
  forgotten,
  versionMismatch,
}

/// Everything the desktop's screens need to know about the link.
@freezed
abstract class DesktopLinkStatusModel with _$DesktopLinkStatusModel {
  const factory DesktopLinkStatusModel({
    required DesktopLinkPhase phase,
    required List<DiscoveredPhoneModel> nearby,
    required List<PairedPhoneModel> pairedPhones,
    String? phoneId,
    String? phoneName,
    String? code,
    @Default(false) bool confirmedHere,
    DesktopLinkProblem? problem,
  }) = _DesktopLinkStatusModel;
}
