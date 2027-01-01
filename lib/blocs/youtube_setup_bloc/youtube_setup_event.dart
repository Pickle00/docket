part of 'youtube_setup_bloc.dart';

@freezed
abstract class YoutubeSetupEvent with _$YoutubeSetupEvent {
  const factory YoutubeSetupEvent.started() = YoutubeSetupStarted;
  const factory YoutubeSetupEvent.keyCopied() = YoutubeKeyCopied;
  const factory YoutubeSetupEvent.folderOpened() = YoutubeFolderOpened;

  /// Forgets the key, so that the extension is no longer let in.
  const factory YoutubeSetupEvent.disconnected() = YoutubeDisconnected;
}
