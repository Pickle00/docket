import 'package:docket/models/volume_model/volume_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stream_model.freezed.dart';
part 'stream_model.g.dart';

/// Whether the PC reaches OBS. `refused` means that OBS did not take the
/// password.
enum StreamPhase { closed, refused, ready }

/// The pictures a scene or a source can have.
enum SceneIcon {
  gamepad,
  chat,
  cup,
  hourglass,
  image,
  music,
  camera,
  mic,
  monitor,
  star,
  heart,
  headphones,
}

/// The stream, as the PC sends it to the phone. Colors are 0xRRGGBB.
@freezed
abstract class StreamModel with _$StreamModel {
  const factory StreamModel({
    @JsonKey(unknownEnumValue: StreamPhase.closed) required StreamPhase phase,
    @Default(false) bool live,
    @Default(0) int liveMs,
    @Default(false) bool recording,
    @Default(0) int recordingMs,

    /// Whether the replay buffer runs, so that a clip can be saved.
    @Default(false) bool clips,

    /// Goes up with every clip that OBS saved.
    @Default(0) int clipsSaved,

    /// Null while not live.
    int? kbps,
    double? dropped,
    @Default(<StreamSceneModel>[]) List<StreamSceneModel> scenes,
    @Default(<StreamSourceModel>[]) List<StreamSourceModel> sources,

    /// The microphone and the other sounds of the OBS mixer.
    VolumeChannelModel? microphone,
    @Default(<VolumeChannelModel>[]) List<VolumeChannelModel> audio,
    @Default(true) bool timerEverywhere,
  }) = _StreamModel;

  factory StreamModel.fromJson(Map<String, dynamic> json) =>
      _$StreamModelFromJson(json);
}

@freezed
abstract class StreamSceneModel with _$StreamSceneModel {
  const factory StreamSceneModel({
    required int id,
    required String name,
    @JsonKey(unknownEnumValue: SceneIcon.star) required SceneIcon icon,
    required int color,
    required bool active,
  }) = _StreamSceneModel;

  factory StreamSceneModel.fromJson(Map<String, dynamic> json) =>
      _$StreamSceneModelFromJson(json);
}

/// A sound or camera of OBS that has its own button.
@freezed
abstract class StreamSourceModel with _$StreamSourceModel {
  const factory StreamSourceModel({
    required int id,
    required String name,
    @JsonKey(unknownEnumValue: SceneIcon.star) required SceneIcon icon,
    required int color,
    required bool on,
  }) = _StreamSourceModel;

  factory StreamSourceModel.fromJson(Map<String, dynamic> json) =>
      _$StreamSourceModelFromJson(json);
}

/// Everything the phone may ask OBS to do. The ids are the PC's own numbers.
@freezed
sealed class StreamCommand with _$StreamCommand {
  const factory StreamCommand.scene(int id) = SelectScene;
  const factory StreamCommand.streaming({required bool on}) = SetStreaming;
  const factory StreamCommand.recording({required bool on}) = SetRecording;
  const factory StreamCommand.clip() = SaveClip;
  const factory StreamCommand.source(int id, {required bool on}) = SetSource;
  const factory StreamCommand.level(int id, int level) = SetStreamLevel;
  const factory StreamCommand.muted(int id, {required bool muted}) =
      SetStreamMuted;
}
