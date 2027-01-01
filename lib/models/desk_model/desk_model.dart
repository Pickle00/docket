import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'desk_model.freezed.dart';

/// Everything the display shows.
@freezed
abstract class DeskModel with _$DeskModel {
  const factory DeskModel({
    /// While false, everything here is from before the connection was lost.
    @Default(true) bool connected,
    SongModel? song,
    CoverModel? cover,
    PlaybackModel? playback,

    /// Null while the PC is still looking for them.
    LyricsModel? lyrics,

    /// Null without a connection, or when the PC has no sound output.
    VolumeModel? volume,

    /// Null while streaming with OBS is not set up on the PC.
    StreamModel? stream,

    /// The apps using the most, while the display asks for them.
    @Default(<AppUsageModel>[]) List<AppUsageModel> apps,

    /// By the number of the app.
    @Default(<int, AppIconModel>{}) Map<int, AppIconModel> icons,

    /// The last minute of readings, newest last.
    @Default(<ReadingModel>[]) List<ReadingModel> history,
  }) = _DeskModel;
}

/// The PC's usage at a moment on this device's own clock.
@freezed
abstract class ReadingModel with _$ReadingModel {
  const factory ReadingModel({
    required Duration at,
    required ResourcesModel resources,
  }) = _ReadingModel;
}

/// One piece of news from the PC.
@freezed
sealed class DeskUpdate with _$DeskUpdate {
  const factory DeskUpdate.song(SongModel? song) = SongUpdate;
  const factory DeskUpdate.cover(int songId, CoverModel? cover) = CoverUpdate;
  const factory DeskUpdate.playback(PlaybackModel playback) = PlaybackUpdate;
  const factory DeskUpdate.lyrics(int songId, LyricsModel lyrics) =
      LyricsUpdate;
  const factory DeskUpdate.resources(ResourcesModel resources) =
      ResourcesUpdate;

  const factory DeskUpdate.volume(VolumeModel? volume) = VolumeUpdate;
  const factory DeskUpdate.apps(List<AppUsageModel> apps) = AppsUpdate;
  const factory DeskUpdate.appIcon(int app, AppIconModel icon) = AppIconUpdate;
  const factory DeskUpdate.stream(StreamModel? stream) = StreamUpdate;

  const factory DeskUpdate.connection({required bool connected}) =
      ConnectionUpdate;
}
