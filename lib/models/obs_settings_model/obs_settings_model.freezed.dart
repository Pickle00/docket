// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'obs_settings_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ObsSettingsModel {

/// Null until it is set up.
 String? get password;/// In the order the phone shows them.
 List<ScenePrefModel> get scenes;/// The sources with their own buttons. Null until somebody chooses.
 List<String>? get sources; bool get timerEverywhere;
/// Create a copy of ObsSettingsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSettingsModelCopyWith<ObsSettingsModel> get copyWith => _$ObsSettingsModelCopyWithImpl<ObsSettingsModel>(this as ObsSettingsModel, _$identity);

  /// Serializes this ObsSettingsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSettingsModel&&(identical(other.password, password) || other.password == password)&&const DeepCollectionEquality().equals(other.scenes, scenes)&&const DeepCollectionEquality().equals(other.sources, sources)&&(identical(other.timerEverywhere, timerEverywhere) || other.timerEverywhere == timerEverywhere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,password,const DeepCollectionEquality().hash(scenes),const DeepCollectionEquality().hash(sources),timerEverywhere);

@override
String toString() {
  return 'ObsSettingsModel(password: $password, scenes: $scenes, sources: $sources, timerEverywhere: $timerEverywhere)';
}


}

/// @nodoc
abstract mixin class $ObsSettingsModelCopyWith<$Res>  {
  factory $ObsSettingsModelCopyWith(ObsSettingsModel value, $Res Function(ObsSettingsModel) _then) = _$ObsSettingsModelCopyWithImpl;
@useResult
$Res call({
 String? password, List<ScenePrefModel> scenes, List<String>? sources, bool timerEverywhere
});




}
/// @nodoc
class _$ObsSettingsModelCopyWithImpl<$Res>
    implements $ObsSettingsModelCopyWith<$Res> {
  _$ObsSettingsModelCopyWithImpl(this._self, this._then);

  final ObsSettingsModel _self;
  final $Res Function(ObsSettingsModel) _then;

/// Create a copy of ObsSettingsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? password = freezed,Object? scenes = null,Object? sources = freezed,Object? timerEverywhere = null,}) {
  return _then(_self.copyWith(
password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,scenes: null == scenes ? _self.scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<ScenePrefModel>,sources: freezed == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,timerEverywhere: null == timerEverywhere ? _self.timerEverywhere : timerEverywhere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ObsSettingsModel].
extension ObsSettingsModelPatterns on ObsSettingsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObsSettingsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObsSettingsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObsSettingsModel value)  $default,){
final _that = this;
switch (_that) {
case _ObsSettingsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObsSettingsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ObsSettingsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? password,  List<ScenePrefModel> scenes,  List<String>? sources,  bool timerEverywhere)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObsSettingsModel() when $default != null:
return $default(_that.password,_that.scenes,_that.sources,_that.timerEverywhere);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? password,  List<ScenePrefModel> scenes,  List<String>? sources,  bool timerEverywhere)  $default,) {final _that = this;
switch (_that) {
case _ObsSettingsModel():
return $default(_that.password,_that.scenes,_that.sources,_that.timerEverywhere);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? password,  List<ScenePrefModel> scenes,  List<String>? sources,  bool timerEverywhere)?  $default,) {final _that = this;
switch (_that) {
case _ObsSettingsModel() when $default != null:
return $default(_that.password,_that.scenes,_that.sources,_that.timerEverywhere);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ObsSettingsModel implements ObsSettingsModel {
  const _ObsSettingsModel({this.password, final  List<ScenePrefModel> scenes = const <ScenePrefModel>[], final  List<String>? sources, this.timerEverywhere = true}): _scenes = scenes,_sources = sources;
  factory _ObsSettingsModel.fromJson(Map<String, dynamic> json) => _$ObsSettingsModelFromJson(json);

/// Null until it is set up.
@override final  String? password;
/// In the order the phone shows them.
 final  List<ScenePrefModel> _scenes;
/// In the order the phone shows them.
@override@JsonKey() List<ScenePrefModel> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}

/// The sources with their own buttons. Null until somebody chooses.
 final  List<String>? _sources;
/// The sources with their own buttons. Null until somebody chooses.
@override List<String>? get sources {
  final value = _sources;
  if (value == null) return null;
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool timerEverywhere;

/// Create a copy of ObsSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObsSettingsModelCopyWith<_ObsSettingsModel> get copyWith => __$ObsSettingsModelCopyWithImpl<_ObsSettingsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ObsSettingsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObsSettingsModel&&(identical(other.password, password) || other.password == password)&&const DeepCollectionEquality().equals(other._scenes, _scenes)&&const DeepCollectionEquality().equals(other._sources, _sources)&&(identical(other.timerEverywhere, timerEverywhere) || other.timerEverywhere == timerEverywhere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,password,const DeepCollectionEquality().hash(_scenes),const DeepCollectionEquality().hash(_sources),timerEverywhere);

@override
String toString() {
  return 'ObsSettingsModel(password: $password, scenes: $scenes, sources: $sources, timerEverywhere: $timerEverywhere)';
}


}

/// @nodoc
abstract mixin class _$ObsSettingsModelCopyWith<$Res> implements $ObsSettingsModelCopyWith<$Res> {
  factory _$ObsSettingsModelCopyWith(_ObsSettingsModel value, $Res Function(_ObsSettingsModel) _then) = __$ObsSettingsModelCopyWithImpl;
@override @useResult
$Res call({
 String? password, List<ScenePrefModel> scenes, List<String>? sources, bool timerEverywhere
});




}
/// @nodoc
class __$ObsSettingsModelCopyWithImpl<$Res>
    implements _$ObsSettingsModelCopyWith<$Res> {
  __$ObsSettingsModelCopyWithImpl(this._self, this._then);

  final _ObsSettingsModel _self;
  final $Res Function(_ObsSettingsModel) _then;

/// Create a copy of ObsSettingsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? password = freezed,Object? scenes = null,Object? sources = freezed,Object? timerEverywhere = null,}) {
  return _then(_ObsSettingsModel(
password: freezed == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String?,scenes: null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<ScenePrefModel>,sources: freezed == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<String>?,timerEverywhere: null == timerEverywhere ? _self.timerEverywhere : timerEverywhere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ScenePrefModel {

 String get key;/// Null to use the name from OBS.
 String? get name;@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon get icon; int get color; bool get shown;
/// Create a copy of ScenePrefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScenePrefModelCopyWith<ScenePrefModel> get copyWith => _$ScenePrefModelCopyWithImpl<ScenePrefModel>(this as ScenePrefModel, _$identity);

  /// Serializes this ScenePrefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScenePrefModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.shown, shown) || other.shown == shown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,icon,color,shown);

@override
String toString() {
  return 'ScenePrefModel(key: $key, name: $name, icon: $icon, color: $color, shown: $shown)';
}


}

/// @nodoc
abstract mixin class $ScenePrefModelCopyWith<$Res>  {
  factory $ScenePrefModelCopyWith(ScenePrefModel value, $Res Function(ScenePrefModel) _then) = _$ScenePrefModelCopyWithImpl;
@useResult
$Res call({
 String key, String? name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool shown
});




}
/// @nodoc
class _$ScenePrefModelCopyWithImpl<$Res>
    implements $ScenePrefModelCopyWith<$Res> {
  _$ScenePrefModelCopyWithImpl(this._self, this._then);

  final ScenePrefModel _self;
  final $Res Function(ScenePrefModel) _then;

/// Create a copy of ScenePrefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = freezed,Object? icon = null,Object? color = null,Object? shown = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,shown: null == shown ? _self.shown : shown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScenePrefModel].
extension ScenePrefModelPatterns on ScenePrefModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScenePrefModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScenePrefModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScenePrefModel value)  $default,){
final _that = this;
switch (_that) {
case _ScenePrefModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScenePrefModel value)?  $default,){
final _that = this;
switch (_that) {
case _ScenePrefModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String? name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool shown)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScenePrefModel() when $default != null:
return $default(_that.key,_that.name,_that.icon,_that.color,_that.shown);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String? name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool shown)  $default,) {final _that = this;
switch (_that) {
case _ScenePrefModel():
return $default(_that.key,_that.name,_that.icon,_that.color,_that.shown);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String? name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool shown)?  $default,) {final _that = this;
switch (_that) {
case _ScenePrefModel() when $default != null:
return $default(_that.key,_that.name,_that.icon,_that.color,_that.shown);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ScenePrefModel implements ScenePrefModel {
  const _ScenePrefModel({required this.key, this.name, @JsonKey(unknownEnumValue: SceneIcon.star) required this.icon, required this.color, this.shown = true});
  factory _ScenePrefModel.fromJson(Map<String, dynamic> json) => _$ScenePrefModelFromJson(json);

@override final  String key;
/// Null to use the name from OBS.
@override final  String? name;
@override@JsonKey(unknownEnumValue: SceneIcon.star) final  SceneIcon icon;
@override final  int color;
@override@JsonKey() final  bool shown;

/// Create a copy of ScenePrefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScenePrefModelCopyWith<_ScenePrefModel> get copyWith => __$ScenePrefModelCopyWithImpl<_ScenePrefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScenePrefModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScenePrefModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.shown, shown) || other.shown == shown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,name,icon,color,shown);

@override
String toString() {
  return 'ScenePrefModel(key: $key, name: $name, icon: $icon, color: $color, shown: $shown)';
}


}

/// @nodoc
abstract mixin class _$ScenePrefModelCopyWith<$Res> implements $ScenePrefModelCopyWith<$Res> {
  factory _$ScenePrefModelCopyWith(_ScenePrefModel value, $Res Function(_ScenePrefModel) _then) = __$ScenePrefModelCopyWithImpl;
@override @useResult
$Res call({
 String key, String? name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool shown
});




}
/// @nodoc
class __$ScenePrefModelCopyWithImpl<$Res>
    implements _$ScenePrefModelCopyWith<$Res> {
  __$ScenePrefModelCopyWithImpl(this._self, this._then);

  final _ScenePrefModel _self;
  final $Res Function(_ScenePrefModel) _then;

/// Create a copy of ScenePrefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = freezed,Object? icon = null,Object? color = null,Object? shown = null,}) {
  return _then(_ScenePrefModel(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,shown: null == shown ? _self.shown : shown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
