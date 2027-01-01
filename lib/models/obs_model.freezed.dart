// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'obs_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ObsModel {

 ObsPhase get phase;/// In the order OBS lists them.
 List<ObsSceneModel> get scenes; String? get currentScene; List<ObsSourceModel> get sources; bool get live; int get liveMs; int? get kbps; int get skippedFrames; int get totalFrames; bool get recording; int get recordingMs; bool get clips; int get clipsSaved;
/// Create a copy of ObsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsModelCopyWith<ObsModel> get copyWith => _$ObsModelCopyWithImpl<ObsModel>(this as ObsModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsModel&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.scenes, scenes)&&(identical(other.currentScene, currentScene) || other.currentScene == currentScene)&&const DeepCollectionEquality().equals(other.sources, sources)&&(identical(other.live, live) || other.live == live)&&(identical(other.liveMs, liveMs) || other.liveMs == liveMs)&&(identical(other.kbps, kbps) || other.kbps == kbps)&&(identical(other.skippedFrames, skippedFrames) || other.skippedFrames == skippedFrames)&&(identical(other.totalFrames, totalFrames) || other.totalFrames == totalFrames)&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.recordingMs, recordingMs) || other.recordingMs == recordingMs)&&(identical(other.clips, clips) || other.clips == clips)&&(identical(other.clipsSaved, clipsSaved) || other.clipsSaved == clipsSaved));
}


@override
int get hashCode => Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(scenes),currentScene,const DeepCollectionEquality().hash(sources),live,liveMs,kbps,skippedFrames,totalFrames,recording,recordingMs,clips,clipsSaved);

@override
String toString() {
  return 'ObsModel(phase: $phase, scenes: $scenes, currentScene: $currentScene, sources: $sources, live: $live, liveMs: $liveMs, kbps: $kbps, skippedFrames: $skippedFrames, totalFrames: $totalFrames, recording: $recording, recordingMs: $recordingMs, clips: $clips, clipsSaved: $clipsSaved)';
}


}

/// @nodoc
abstract mixin class $ObsModelCopyWith<$Res>  {
  factory $ObsModelCopyWith(ObsModel value, $Res Function(ObsModel) _then) = _$ObsModelCopyWithImpl;
@useResult
$Res call({
 ObsPhase phase, List<ObsSceneModel> scenes, String? currentScene, List<ObsSourceModel> sources, bool live, int liveMs, int? kbps, int skippedFrames, int totalFrames, bool recording, int recordingMs, bool clips, int clipsSaved
});




}
/// @nodoc
class _$ObsModelCopyWithImpl<$Res>
    implements $ObsModelCopyWith<$Res> {
  _$ObsModelCopyWithImpl(this._self, this._then);

  final ObsModel _self;
  final $Res Function(ObsModel) _then;

/// Create a copy of ObsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? scenes = null,Object? currentScene = freezed,Object? sources = null,Object? live = null,Object? liveMs = null,Object? kbps = freezed,Object? skippedFrames = null,Object? totalFrames = null,Object? recording = null,Object? recordingMs = null,Object? clips = null,Object? clipsSaved = null,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ObsPhase,scenes: null == scenes ? _self.scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<ObsSceneModel>,currentScene: freezed == currentScene ? _self.currentScene : currentScene // ignore: cast_nullable_to_non_nullable
as String?,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<ObsSourceModel>,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as bool,liveMs: null == liveMs ? _self.liveMs : liveMs // ignore: cast_nullable_to_non_nullable
as int,kbps: freezed == kbps ? _self.kbps : kbps // ignore: cast_nullable_to_non_nullable
as int?,skippedFrames: null == skippedFrames ? _self.skippedFrames : skippedFrames // ignore: cast_nullable_to_non_nullable
as int,totalFrames: null == totalFrames ? _self.totalFrames : totalFrames // ignore: cast_nullable_to_non_nullable
as int,recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as bool,recordingMs: null == recordingMs ? _self.recordingMs : recordingMs // ignore: cast_nullable_to_non_nullable
as int,clips: null == clips ? _self.clips : clips // ignore: cast_nullable_to_non_nullable
as bool,clipsSaved: null == clipsSaved ? _self.clipsSaved : clipsSaved // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ObsModel].
extension ObsModelPatterns on ObsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObsModel value)  $default,){
final _that = this;
switch (_that) {
case _ObsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObsModel value)?  $default,){
final _that = this;
switch (_that) {
case _ObsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ObsPhase phase,  List<ObsSceneModel> scenes,  String? currentScene,  List<ObsSourceModel> sources,  bool live,  int liveMs,  int? kbps,  int skippedFrames,  int totalFrames,  bool recording,  int recordingMs,  bool clips,  int clipsSaved)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObsModel() when $default != null:
return $default(_that.phase,_that.scenes,_that.currentScene,_that.sources,_that.live,_that.liveMs,_that.kbps,_that.skippedFrames,_that.totalFrames,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ObsPhase phase,  List<ObsSceneModel> scenes,  String? currentScene,  List<ObsSourceModel> sources,  bool live,  int liveMs,  int? kbps,  int skippedFrames,  int totalFrames,  bool recording,  int recordingMs,  bool clips,  int clipsSaved)  $default,) {final _that = this;
switch (_that) {
case _ObsModel():
return $default(_that.phase,_that.scenes,_that.currentScene,_that.sources,_that.live,_that.liveMs,_that.kbps,_that.skippedFrames,_that.totalFrames,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ObsPhase phase,  List<ObsSceneModel> scenes,  String? currentScene,  List<ObsSourceModel> sources,  bool live,  int liveMs,  int? kbps,  int skippedFrames,  int totalFrames,  bool recording,  int recordingMs,  bool clips,  int clipsSaved)?  $default,) {final _that = this;
switch (_that) {
case _ObsModel() when $default != null:
return $default(_that.phase,_that.scenes,_that.currentScene,_that.sources,_that.live,_that.liveMs,_that.kbps,_that.skippedFrames,_that.totalFrames,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved);case _:
  return null;

}
}

}

/// @nodoc


class _ObsModel implements ObsModel {
  const _ObsModel({required this.phase, final  List<ObsSceneModel> scenes = const <ObsSceneModel>[], this.currentScene, final  List<ObsSourceModel> sources = const <ObsSourceModel>[], this.live = false, this.liveMs = 0, this.kbps, this.skippedFrames = 0, this.totalFrames = 0, this.recording = false, this.recordingMs = 0, this.clips = false, this.clipsSaved = 0}): _scenes = scenes,_sources = sources;
  

@override final  ObsPhase phase;
/// In the order OBS lists them.
 final  List<ObsSceneModel> _scenes;
/// In the order OBS lists them.
@override@JsonKey() List<ObsSceneModel> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}

@override final  String? currentScene;
 final  List<ObsSourceModel> _sources;
@override@JsonKey() List<ObsSourceModel> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

@override@JsonKey() final  bool live;
@override@JsonKey() final  int liveMs;
@override final  int? kbps;
@override@JsonKey() final  int skippedFrames;
@override@JsonKey() final  int totalFrames;
@override@JsonKey() final  bool recording;
@override@JsonKey() final  int recordingMs;
@override@JsonKey() final  bool clips;
@override@JsonKey() final  int clipsSaved;

/// Create a copy of ObsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObsModelCopyWith<_ObsModel> get copyWith => __$ObsModelCopyWithImpl<_ObsModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObsModel&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._scenes, _scenes)&&(identical(other.currentScene, currentScene) || other.currentScene == currentScene)&&const DeepCollectionEquality().equals(other._sources, _sources)&&(identical(other.live, live) || other.live == live)&&(identical(other.liveMs, liveMs) || other.liveMs == liveMs)&&(identical(other.kbps, kbps) || other.kbps == kbps)&&(identical(other.skippedFrames, skippedFrames) || other.skippedFrames == skippedFrames)&&(identical(other.totalFrames, totalFrames) || other.totalFrames == totalFrames)&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.recordingMs, recordingMs) || other.recordingMs == recordingMs)&&(identical(other.clips, clips) || other.clips == clips)&&(identical(other.clipsSaved, clipsSaved) || other.clipsSaved == clipsSaved));
}


@override
int get hashCode => Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_scenes),currentScene,const DeepCollectionEquality().hash(_sources),live,liveMs,kbps,skippedFrames,totalFrames,recording,recordingMs,clips,clipsSaved);

@override
String toString() {
  return 'ObsModel(phase: $phase, scenes: $scenes, currentScene: $currentScene, sources: $sources, live: $live, liveMs: $liveMs, kbps: $kbps, skippedFrames: $skippedFrames, totalFrames: $totalFrames, recording: $recording, recordingMs: $recordingMs, clips: $clips, clipsSaved: $clipsSaved)';
}


}

/// @nodoc
abstract mixin class _$ObsModelCopyWith<$Res> implements $ObsModelCopyWith<$Res> {
  factory _$ObsModelCopyWith(_ObsModel value, $Res Function(_ObsModel) _then) = __$ObsModelCopyWithImpl;
@override @useResult
$Res call({
 ObsPhase phase, List<ObsSceneModel> scenes, String? currentScene, List<ObsSourceModel> sources, bool live, int liveMs, int? kbps, int skippedFrames, int totalFrames, bool recording, int recordingMs, bool clips, int clipsSaved
});




}
/// @nodoc
class __$ObsModelCopyWithImpl<$Res>
    implements _$ObsModelCopyWith<$Res> {
  __$ObsModelCopyWithImpl(this._self, this._then);

  final _ObsModel _self;
  final $Res Function(_ObsModel) _then;

/// Create a copy of ObsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? scenes = null,Object? currentScene = freezed,Object? sources = null,Object? live = null,Object? liveMs = null,Object? kbps = freezed,Object? skippedFrames = null,Object? totalFrames = null,Object? recording = null,Object? recordingMs = null,Object? clips = null,Object? clipsSaved = null,}) {
  return _then(_ObsModel(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as ObsPhase,scenes: null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<ObsSceneModel>,currentScene: freezed == currentScene ? _self.currentScene : currentScene // ignore: cast_nullable_to_non_nullable
as String?,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<ObsSourceModel>,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as bool,liveMs: null == liveMs ? _self.liveMs : liveMs // ignore: cast_nullable_to_non_nullable
as int,kbps: freezed == kbps ? _self.kbps : kbps // ignore: cast_nullable_to_non_nullable
as int?,skippedFrames: null == skippedFrames ? _self.skippedFrames : skippedFrames // ignore: cast_nullable_to_non_nullable
as int,totalFrames: null == totalFrames ? _self.totalFrames : totalFrames // ignore: cast_nullable_to_non_nullable
as int,recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as bool,recordingMs: null == recordingMs ? _self.recordingMs : recordingMs // ignore: cast_nullable_to_non_nullable
as int,clips: null == clips ? _self.clips : clips // ignore: cast_nullable_to_non_nullable
as bool,clipsSaved: null == clipsSaved ? _self.clipsSaved : clipsSaved // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ObsSceneModel {

 String get key; String get name;
/// Create a copy of ObsSceneModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSceneModelCopyWith<ObsSceneModel> get copyWith => _$ObsSceneModelCopyWithImpl<ObsSceneModel>(this as ObsSceneModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSceneModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,key,name);

@override
String toString() {
  return 'ObsSceneModel(key: $key, name: $name)';
}


}

/// @nodoc
abstract mixin class $ObsSceneModelCopyWith<$Res>  {
  factory $ObsSceneModelCopyWith(ObsSceneModel value, $Res Function(ObsSceneModel) _then) = _$ObsSceneModelCopyWithImpl;
@useResult
$Res call({
 String key, String name
});




}
/// @nodoc
class _$ObsSceneModelCopyWithImpl<$Res>
    implements $ObsSceneModelCopyWith<$Res> {
  _$ObsSceneModelCopyWithImpl(this._self, this._then);

  final ObsSceneModel _self;
  final $Res Function(ObsSceneModel) _then;

/// Create a copy of ObsSceneModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ObsSceneModel].
extension ObsSceneModelPatterns on ObsSceneModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObsSceneModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObsSceneModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObsSceneModel value)  $default,){
final _that = this;
switch (_that) {
case _ObsSceneModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObsSceneModel value)?  $default,){
final _that = this;
switch (_that) {
case _ObsSceneModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObsSceneModel() when $default != null:
return $default(_that.key,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name)  $default,) {final _that = this;
switch (_that) {
case _ObsSceneModel():
return $default(_that.key,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name)?  $default,) {final _that = this;
switch (_that) {
case _ObsSceneModel() when $default != null:
return $default(_that.key,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _ObsSceneModel implements ObsSceneModel {
  const _ObsSceneModel({required this.key, required this.name});
  

@override final  String key;
@override final  String name;

/// Create a copy of ObsSceneModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObsSceneModelCopyWith<_ObsSceneModel> get copyWith => __$ObsSceneModelCopyWithImpl<_ObsSceneModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObsSceneModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,key,name);

@override
String toString() {
  return 'ObsSceneModel(key: $key, name: $name)';
}


}

/// @nodoc
abstract mixin class _$ObsSceneModelCopyWith<$Res> implements $ObsSceneModelCopyWith<$Res> {
  factory _$ObsSceneModelCopyWith(_ObsSceneModel value, $Res Function(_ObsSceneModel) _then) = __$ObsSceneModelCopyWithImpl;
@override @useResult
$Res call({
 String key, String name
});




}
/// @nodoc
class __$ObsSceneModelCopyWithImpl<$Res>
    implements _$ObsSceneModelCopyWith<$Res> {
  __$ObsSceneModelCopyWithImpl(this._self, this._then);

  final _ObsSceneModel _self;
  final $Res Function(_ObsSceneModel) _then;

/// Create a copy of ObsSceneModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,}) {
  return _then(_ObsSceneModel(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ObsSourceModel {

 String get key; String get name; ObsSourceKind get kind;/// Heard, or for a camera, shown in the current scene.
 bool get on;/// From 0 to 100. Zero for a camera.
 int get level;
/// Create a copy of ObsSourceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSourceModelCopyWith<ObsSourceModel> get copyWith => _$ObsSourceModelCopyWithImpl<ObsSourceModel>(this as ObsSourceModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSourceModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.on, on) || other.on == on)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,key,name,kind,on,level);

@override
String toString() {
  return 'ObsSourceModel(key: $key, name: $name, kind: $kind, on: $on, level: $level)';
}


}

/// @nodoc
abstract mixin class $ObsSourceModelCopyWith<$Res>  {
  factory $ObsSourceModelCopyWith(ObsSourceModel value, $Res Function(ObsSourceModel) _then) = _$ObsSourceModelCopyWithImpl;
@useResult
$Res call({
 String key, String name, ObsSourceKind kind, bool on, int level
});




}
/// @nodoc
class _$ObsSourceModelCopyWithImpl<$Res>
    implements $ObsSourceModelCopyWith<$Res> {
  _$ObsSourceModelCopyWithImpl(this._self, this._then);

  final ObsSourceModel _self;
  final $Res Function(ObsSourceModel) _then;

/// Create a copy of ObsSourceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? name = null,Object? kind = null,Object? on = null,Object? level = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ObsSourceKind,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ObsSourceModel].
extension ObsSourceModelPatterns on ObsSourceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ObsSourceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ObsSourceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ObsSourceModel value)  $default,){
final _that = this;
switch (_that) {
case _ObsSourceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ObsSourceModel value)?  $default,){
final _that = this;
switch (_that) {
case _ObsSourceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String name,  ObsSourceKind kind,  bool on,  int level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ObsSourceModel() when $default != null:
return $default(_that.key,_that.name,_that.kind,_that.on,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String name,  ObsSourceKind kind,  bool on,  int level)  $default,) {final _that = this;
switch (_that) {
case _ObsSourceModel():
return $default(_that.key,_that.name,_that.kind,_that.on,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String name,  ObsSourceKind kind,  bool on,  int level)?  $default,) {final _that = this;
switch (_that) {
case _ObsSourceModel() when $default != null:
return $default(_that.key,_that.name,_that.kind,_that.on,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _ObsSourceModel implements ObsSourceModel {
  const _ObsSourceModel({required this.key, required this.name, required this.kind, required this.on, this.level = 0});
  

@override final  String key;
@override final  String name;
@override final  ObsSourceKind kind;
/// Heard, or for a camera, shown in the current scene.
@override final  bool on;
/// From 0 to 100. Zero for a camera.
@override@JsonKey() final  int level;

/// Create a copy of ObsSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ObsSourceModelCopyWith<_ObsSourceModel> get copyWith => __$ObsSourceModelCopyWithImpl<_ObsSourceModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ObsSourceModel&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.on, on) || other.on == on)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,key,name,kind,on,level);

@override
String toString() {
  return 'ObsSourceModel(key: $key, name: $name, kind: $kind, on: $on, level: $level)';
}


}

/// @nodoc
abstract mixin class _$ObsSourceModelCopyWith<$Res> implements $ObsSourceModelCopyWith<$Res> {
  factory _$ObsSourceModelCopyWith(_ObsSourceModel value, $Res Function(_ObsSourceModel) _then) = __$ObsSourceModelCopyWithImpl;
@override @useResult
$Res call({
 String key, String name, ObsSourceKind kind, bool on, int level
});




}
/// @nodoc
class __$ObsSourceModelCopyWithImpl<$Res>
    implements _$ObsSourceModelCopyWith<$Res> {
  __$ObsSourceModelCopyWithImpl(this._self, this._then);

  final _ObsSourceModel _self;
  final $Res Function(_ObsSourceModel) _then;

/// Create a copy of ObsSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = null,Object? kind = null,Object? on = null,Object? level = null,}) {
  return _then(_ObsSourceModel(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ObsSourceKind,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
