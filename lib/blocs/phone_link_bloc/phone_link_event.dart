part of 'phone_link_bloc.dart';

@freezed
abstract class PhoneLinkEvent with _$PhoneLinkEvent {
  const factory PhoneLinkEvent.started() = PhoneLinkStarted;
  const factory PhoneLinkEvent.resumed() = PhoneLinkResumed;
  const factory PhoneLinkEvent.visibilityChanged({required bool visible}) =
      PhoneVisibilityChanged;
  const factory PhoneLinkEvent.codeConfirmed() = PhoneCodeConfirmed;
  const factory PhoneLinkEvent.codeRejected() = PhoneCodeRejected;
  const factory PhoneLinkEvent.renamed({required String name}) = PhoneRenamed;
  const factory PhoneLinkEvent.pcForgotten({required String id}) =
      PhonePcForgotten;
}
