part of 'desktop_link_bloc.dart';

@freezed
abstract class DesktopLinkEvent with _$DesktopLinkEvent {
  const factory DesktopLinkEvent.started() = DesktopLinkStarted;
  const factory DesktopLinkEvent.phoneSelected({
    required DiscoveredPhoneModel phone,
  }) = DesktopPhoneSelected;
  const factory DesktopLinkEvent.addressSubmitted({required String address}) =
      DesktopAddressSubmitted;
  const factory DesktopLinkEvent.pairedPhoneSelected({required String id}) =
      DesktopPairedPhoneSelected;
  const factory DesktopLinkEvent.codeConfirmed() = DesktopCodeConfirmed;
  const factory DesktopLinkEvent.disconnected() = DesktopDisconnected;
  const factory DesktopLinkEvent.pairAgainRequested() =
      DesktopPairAgainRequested;
  const factory DesktopLinkEvent.phoneForgotten({required String id}) =
      DesktopPhoneForgotten;
}
