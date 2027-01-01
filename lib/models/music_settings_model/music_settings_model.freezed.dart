// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'music_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MusicSettingsModel {

 bool get spotify;/// Lets the browser extension in. Null until it is set up.
 String? get youtubeKey;
/// Create a copy of MusicSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MusicSettingsModelCopyWith<MusicSettingsModel> get copyWith => _$MusicSettingsModelCopyWithImpl<MusicSettingsModel>(this as MusicSettingsModel, _$identity);

  /// Serializes this MusicSettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsModel&&(identical(other.spotify, spotify) || other.spotify == spotify)&&(identical(other.youtubeKey, youtubeKey) || other.youtubeKey == youtubeKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotify,youtubeKey);

@override
String toString() {
  return 'MusicSettingsModel(spotify: $spotify, youtubeKey: $youtubeKey)';
}


}

/// @nodoc
abstract mixin class $MusicSettingsModelCopyWith<$Res>  {
  factory $MusicSettingsModelCopyWith(MusicSettingsModel value, $Res Function(MusicSettingsModel) _then) = _$MusicSettingsModelCopyWithImpl;
@useResult
$Res call({
 bool spotify, String? youtubeKey
});




}
/// @nodoc
class _$MusicSettingsModelCopyWithImpl<$Res>
    implements $MusicSettingsModelCopyWith<$Res> {
  _$MusicSettingsModelCopyWithImpl(this._self, this._then);

  final MusicSettingsModel _self;
  final $Res Function(MusicSettingsModel) _then;

/// Create a copy of MusicSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spotify = null,Object? youtubeKey = freezed,}) {
  return _then(_self.copyWith(
spotify: null == spotify ? _self.spotify : spotify // ignore: cast_nullable_to_non_nullable
as bool,youtubeKey: freezed == youtubeKey ? _self.youtubeKey : youtubeKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MusicSettingsModel].
extension MusicSettingsModelPatterns on MusicSettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MusicSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MusicSettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MusicSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _MusicSettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MusicSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _MusicSettingsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool spotify,  String? youtubeKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MusicSettingsModel() when $default != null:
return $default(_that.spotify,_that.youtubeKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool spotify,  String? youtubeKey)  $default,) {final _that = this;
switch (_that) {
case _MusicSettingsModel():
return $default(_that.spotify,_that.youtubeKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool spotify,  String? youtubeKey)?  $default,) {final _that = this;
switch (_that) {
case _MusicSettingsModel() when $default != null:
return $default(_that.spotify,_that.youtubeKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MusicSettingsModel implements MusicSettingsModel {
  const _MusicSettingsModel({this.spotify = true, this.youtubeKey});
  factory _MusicSettingsModel.fromJson(Map<String, dynamic> json) => _$MusicSettingsModelFromJson(json);

@override@JsonKey() final  bool spotify;
/// Lets the browser extension in. Null until it is set up.
@override final  String? youtubeKey;

/// Create a copy of MusicSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MusicSettingsModelCopyWith<_MusicSettingsModel> get copyWith => __$MusicSettingsModelCopyWithImpl<_MusicSettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MusicSettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MusicSettingsModel&&(identical(other.spotify, spotify) || other.spotify == spotify)&&(identical(other.youtubeKey, youtubeKey) || other.youtubeKey == youtubeKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,spotify,youtubeKey);

@override
String toString() {
  return 'MusicSettingsModel(spotify: $spotify, youtubeKey: $youtubeKey)';
}


}

/// @nodoc
abstract mixin class _$MusicSettingsModelCopyWith<$Res> implements $MusicSettingsModelCopyWith<$Res> {
  factory _$MusicSettingsModelCopyWith(_MusicSettingsModel value, $Res Function(_MusicSettingsModel) _then) = __$MusicSettingsModelCopyWithImpl;
@override @useResult
$Res call({
 bool spotify, String? youtubeKey
});




}
/// @nodoc
class __$MusicSettingsModelCopyWithImpl<$Res>
    implements _$MusicSettingsModelCopyWith<$Res> {
  __$MusicSettingsModelCopyWithImpl(this._self, this._then);

  final _MusicSettingsModel _self;
  final $Res Function(_MusicSettingsModel) _then;

/// Create a copy of MusicSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spotify = null,Object? youtubeKey = freezed,}) {
  return _then(_MusicSettingsModel(
spotify: null == spotify ? _self.spotify : spotify // ignore: cast_nullable_to_non_nullable
as bool,youtubeKey: freezed == youtubeKey ? _self.youtubeKey : youtubeKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
