import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_model.freezed.dart';
part 'app_model.g.dart';

/// How much one app on the PC is using.
@freezed
abstract class AppUsageModel with _$AppUsageModel {
  const factory AppUsageModel({
    /// The same number the app has in the volume mixer.
    required int id,
    required String name,

    /// Percent of the whole processor.
    required double cpu,
    required double memoryGb,
  }) = _AppUsageModel;

  factory AppUsageModel.fromJson(Map<String, dynamic> json) =>
      _$AppUsageModelFromJson(json);
}

/// An app's icon as a PNG, and the main color in it, as 0xRRGGBB.
@freezed
abstract class AppIconModel with _$AppIconModel {
  const factory AppIconModel({required Uint8List png, required int color}) =
      _AppIconModel;
}
