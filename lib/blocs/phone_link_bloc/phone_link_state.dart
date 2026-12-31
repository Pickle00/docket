part of 'phone_link_bloc.dart';

@freezed
abstract class PhoneLinkState with _$PhoneLinkState {
  const factory PhoneLinkState.initial() = PhoneLinkInitial;
  const factory PhoneLinkState.loading() = PhoneLinkLoading;
  const factory PhoneLinkState.success({required PhoneLinkStatusModel status}) =
      PhoneLinkSuccess;
  const factory PhoneLinkState.error({required String error}) = PhoneLinkError;
}
