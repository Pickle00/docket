// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'desk_place_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeskPlaceModel _$DeskPlaceModelFromJson(Map<String, dynamic> json) =>
    _DeskPlaceModel(
      pages:
          (json['pages'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              $enumDecode(_$DeskPanelEnumMap, k),
              (e as num).toInt(),
            ),
          ) ??
          const <DeskPanel, int>{},
    );

Map<String, dynamic> _$DeskPlaceModelToJson(
  _DeskPlaceModel instance,
) => <String, dynamic>{
  'pages': instance.pages.map((k, e) => MapEntry(_$DeskPanelEnumMap[k]!, e)),
};

const _$DeskPanelEnumMap = {
  DeskPanel.screens: 'screens',
  DeskPanel.home: 'home',
  DeskPanel.music: 'music',
  DeskPanel.pc: 'pc',
  DeskPanel.stream: 'stream',
};
