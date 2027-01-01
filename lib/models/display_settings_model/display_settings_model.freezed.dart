// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisplaySettingsModel {

 NightMode get night; int get nightFrom; int get nightTo;
/// Create a copy of DisplaySettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsModelCopyWith<DisplaySettingsModel> get copyWith => _$DisplaySettingsModelCopyWithImpl<DisplaySettingsModel>(this as DisplaySettingsModel, _$identity);

  /// Serializes this DisplaySettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsModel&&(identical(other.night, night) || other.night == night)&&(identical(other.nightFrom, nightFrom) || other.nightFrom == nightFrom)&&(identical(other.nightTo, nightTo) || other.nightTo == nightTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,night,nightFrom,nightTo);

@override
String toString() {
  return 'DisplaySettingsModel(night: $night, nightFrom: $nightFrom, nightTo: $nightTo)';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsModelCopyWith<$Res>  {
  factory $DisplaySettingsModelCopyWith(DisplaySettingsModel value, $Res Function(DisplaySettingsModel) _then) = _$DisplaySettingsModelCopyWithImpl;
@useResult
$Res call({
 NightMode night, int nightFrom, int nightTo
});




}
/// @nodoc
class _$DisplaySettingsModelCopyWithImpl<$Res>
    implements $DisplaySettingsModelCopyWith<$Res> {
  _$DisplaySettingsModelCopyWithImpl(this._self, this._then);

  final DisplaySettingsModel _self;
  final $Res Function(DisplaySettingsModel) _then;

/// Create a copy of DisplaySettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? night = null,Object? nightFrom = null,Object? nightTo = null,}) {
  return _then(_self.copyWith(
night: null == night ? _self.night : night // ignore: cast_nullable_to_non_nullable
as NightMode,nightFrom: null == nightFrom ? _self.nightFrom : nightFrom // ignore: cast_nullable_to_non_nullable
as int,nightTo: null == nightTo ? _self.nightTo : nightTo // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplaySettingsModel].
extension DisplaySettingsModelPatterns on DisplaySettingsModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplaySettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplaySettingsModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplaySettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _DisplaySettingsModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplaySettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _DisplaySettingsModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NightMode night,  int nightFrom,  int nightTo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplaySettingsModel() when $default != null:
return $default(_that.night,_that.nightFrom,_that.nightTo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NightMode night,  int nightFrom,  int nightTo)  $default,) {final _that = this;
switch (_that) {
case _DisplaySettingsModel():
return $default(_that.night,_that.nightFrom,_that.nightTo);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NightMode night,  int nightFrom,  int nightTo)?  $default,) {final _that = this;
switch (_that) {
case _DisplaySettingsModel() when $default != null:
return $default(_that.night,_that.nightFrom,_that.nightTo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisplaySettingsModel implements DisplaySettingsModel {
  const _DisplaySettingsModel({this.night = NightMode.off, this.nightFrom = 1320, this.nightTo = 420});
  factory _DisplaySettingsModel.fromJson(Map<String, dynamic> json) => _$DisplaySettingsModelFromJson(json);

@override@JsonKey() final  NightMode night;
@override@JsonKey() final  int nightFrom;
@override@JsonKey() final  int nightTo;

/// Create a copy of DisplaySettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplaySettingsModelCopyWith<_DisplaySettingsModel> get copyWith => __$DisplaySettingsModelCopyWithImpl<_DisplaySettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisplaySettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplaySettingsModel&&(identical(other.night, night) || other.night == night)&&(identical(other.nightFrom, nightFrom) || other.nightFrom == nightFrom)&&(identical(other.nightTo, nightTo) || other.nightTo == nightTo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,night,nightFrom,nightTo);

@override
String toString() {
  return 'DisplaySettingsModel(night: $night, nightFrom: $nightFrom, nightTo: $nightTo)';
}


}

/// @nodoc
abstract mixin class _$DisplaySettingsModelCopyWith<$Res> implements $DisplaySettingsModelCopyWith<$Res> {
  factory _$DisplaySettingsModelCopyWith(_DisplaySettingsModel value, $Res Function(_DisplaySettingsModel) _then) = __$DisplaySettingsModelCopyWithImpl;
@override @useResult
$Res call({
 NightMode night, int nightFrom, int nightTo
});




}
/// @nodoc
class __$DisplaySettingsModelCopyWithImpl<$Res>
    implements _$DisplaySettingsModelCopyWith<$Res> {
  __$DisplaySettingsModelCopyWithImpl(this._self, this._then);

  final _DisplaySettingsModel _self;
  final $Res Function(_DisplaySettingsModel) _then;

/// Create a copy of DisplaySettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? night = null,Object? nightFrom = null,Object? nightTo = null,}) {
  return _then(_DisplaySettingsModel(
night: null == night ? _self.night : night // ignore: cast_nullable_to_non_nullable
as NightMode,nightFrom: null == nightFrom ? _self.nightFrom : nightFrom // ignore: cast_nullable_to_non_nullable
as int,nightTo: null == nightTo ? _self.nightTo : nightTo // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
