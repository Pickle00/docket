part of 'youtube_setup_bloc.dart';

@freezed
abstract class YoutubeSetupState with _$YoutubeSetupState {
  const factory YoutubeSetupState.initial() = YoutubeSetupInitial;
  const factory YoutubeSetupState.loading() = YoutubeSetupLoading;
  const factory YoutubeSetupState.success({
    required ExtensionLink link,
    @Default(false) bool copied,

    /// What the extension says is playing.
    PlayerModel? player,
    String? problem,
  }) = YoutubeSetupSuccess;
  const factory YoutubeSetupState.error({required String error}) =
      YoutubeSetupError;
}
