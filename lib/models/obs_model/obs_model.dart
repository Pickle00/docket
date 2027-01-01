import 'package:freezed_annotation/freezed_annotation.dart';

part 'obs_model.freezed.dart';

/// `off` means that no password is set, so Docket leaves OBS alone.
enum ObsPhase { off, closed, refused, ready }

enum ObsSourceKind { audio, microphone, camera }

/// What OBS on this PC reports.
@freezed
abstract class ObsModel with _$ObsModel {
  const factory ObsModel({
    required ObsPhase phase,

    /// In the order OBS lists them.
    @Default(<ObsSceneModel>[]) List<ObsSceneModel> scenes,
    String? currentScene,
    @Default(<ObsSourceModel>[]) List<ObsSourceModel> sources,
    @Default(false) bool live,
    @Default(0) int liveMs,
    int? kbps,
    @Default(0) int skippedFrames,
    @Default(0) int totalFrames,
    @Default(false) bool recording,
    @Default(0) int recordingMs,
    @Default(false) bool clips,
    @Default(0) int clipsSaved,
  }) = _ObsModel;
}

/// [key] stays the same when a scene is renamed, where OBS gives it an id.
@freezed
abstract class ObsSceneModel with _$ObsSceneModel {
  const factory ObsSceneModel({required String key, required String name}) =
      _ObsSceneModel;
}

@freezed
abstract class ObsSourceModel with _$ObsSourceModel {
  const factory ObsSourceModel({
    required String key,
    required String name,
    required ObsSourceKind kind,

    /// Heard, or for a camera, shown in the current scene.
    required bool on,

    /// From 0 to 100. Zero for a camera.
    @Default(0) int level,
  }) = _ObsSourceModel;
}
