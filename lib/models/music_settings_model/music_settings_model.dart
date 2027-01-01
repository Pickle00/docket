import 'package:freezed_annotation/freezed_annotation.dart';

part 'music_settings_model.freezed.dart';
part 'music_settings_model.g.dart';

/// Which music apps the PC follows.
@freezed
abstract class MusicSettingsModel with _$MusicSettingsModel {
  const factory MusicSettingsModel({
    @Default(true) bool spotify,

    /// Lets the browser extension in. Null until it is set up.
    String? youtubeKey,
  }) = _MusicSettingsModel;

  factory MusicSettingsModel.fromJson(Map<String, dynamic> json) =>
      _$MusicSettingsModelFromJson(json);
}
