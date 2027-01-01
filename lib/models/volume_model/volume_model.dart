import 'package:freezed_annotation/freezed_annotation.dart';

part 'volume_model.freezed.dart';
part 'volume_model.g.dart';

/// The PC's volume mixer.
@freezed
abstract class VolumeModel with _$VolumeModel {
  const factory VolumeModel({
    required VolumeChannelModel master,

    /// Null when the PC has no microphone.
    VolumeChannelModel? microphone,
    @Default(<VolumeChannelModel>[]) List<VolumeChannelModel> apps,
  }) = _VolumeModel;

  factory VolumeModel.fromJson(Map<String, dynamic> json) =>
      _$VolumeModelFromJson(json);
}

/// One bar of the mixer: the whole PC, its microphone, or one app on it.
@freezed
abstract class VolumeChannelModel with _$VolumeChannelModel {
  const factory VolumeChannelModel({
    required int id,

    /// Empty for the whole PC and the microphone.
    required String name,

    /// From 0 to 100.
    required int level,
    required bool muted,
  }) = _VolumeChannelModel;

  factory VolumeChannelModel.fromJson(Map<String, dynamic> json) =>
      _$VolumeChannelModelFromJson(json);
}
