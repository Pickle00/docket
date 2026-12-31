part of 'desktop_link_bloc.dart';

@freezed
abstract class DesktopLinkState with _$DesktopLinkState {
  const factory DesktopLinkState.initial() = DesktopLinkInitial;
  const factory DesktopLinkState.loading() = DesktopLinkLoading;
  const factory DesktopLinkState.success({
    required DesktopLinkStatusModel status,
  }) = DesktopLinkSuccess;
  const factory DesktopLinkState.error({required String error}) =
      DesktopLinkError;
}
