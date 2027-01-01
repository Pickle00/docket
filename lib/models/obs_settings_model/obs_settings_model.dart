import 'package:docket/models/stream_model/stream_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'obs_settings_model.freezed.dart';
part 'obs_settings_model.g.dart';

/// How the PC reaches OBS, and how its scenes look on the phone.
@freezed
abstract class ObsSettingsModel with _$ObsSettingsModel {
  const factory ObsSettingsModel({
    /// Null until it is set up.
    String? password,

    /// In the order the phone shows them.
    @Default(<ScenePrefModel>[]) List<ScenePrefModel> scenes,

    /// The sources with their own buttons. Null until somebody chooses.
    List<String>? sources,
    @Default(true) bool timerEverywhere,
  }) = _ObsSettingsModel;

  factory ObsSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$ObsSettingsModelFromJson(json);
}

@freezed
abstract class ScenePrefModel with _$ScenePrefModel {
  const factory ScenePrefModel({
    required String key,

    /// Null to use the name from OBS.
    String? name,
    @JsonKey(unknownEnumValue: SceneIcon.star) required SceneIcon icon,
    required int color,
    @Default(true) bool shown,
  }) = _ScenePrefModel;

  factory ScenePrefModel.fromJson(Map<String, dynamic> json) =>
      _$ScenePrefModelFromJson(json);
}
