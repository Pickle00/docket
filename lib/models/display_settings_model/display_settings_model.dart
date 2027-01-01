import 'package:freezed_annotation/freezed_annotation.dart';

part 'display_settings_model.freezed.dart';
part 'display_settings_model.g.dart';

enum NightMode { off, on, scheduled }

/// How the phone shows the display. Times are minutes since midnight.
@freezed
abstract class DisplaySettingsModel with _$DisplaySettingsModel {
  const factory DisplaySettingsModel({
    @Default(NightMode.off) NightMode night,
    @Default(1320) int nightFrom,
    @Default(420) int nightTo,
  }) = _DisplaySettingsModel;

  factory DisplaySettingsModel.fromJson(Map<String, dynamic> json) =>
      _$DisplaySettingsModelFromJson(json);
}
