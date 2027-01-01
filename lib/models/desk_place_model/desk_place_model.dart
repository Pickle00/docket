import 'package:freezed_annotation/freezed_annotation.dart';

part 'desk_place_model.freezed.dart';
part 'desk_place_model.g.dart';

/// A set of pages to swipe through: the screens side by side, and the panels
/// one above the other on Home, Music, PC and Stream.
enum DeskPanel { screens, home, music, pc, stream }

/// Which page each set was left on. A set that is not here is on its first.
@freezed
abstract class DeskPlaceModel with _$DeskPlaceModel {
  const factory DeskPlaceModel({
    @Default(<DeskPanel, int>{}) Map<DeskPanel, int> pages,
  }) = _DeskPlaceModel;

  factory DeskPlaceModel.fromJson(Map<String, dynamic> json) =>
      _$DeskPlaceModelFromJson(json);
}
