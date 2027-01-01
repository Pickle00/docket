// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StreamModel {

@JsonKey(unknownEnumValue: StreamPhase.closed) StreamPhase get phase; bool get live; int get liveMs; bool get recording; int get recordingMs;/// Whether the replay buffer runs, so that a clip can be saved.
 bool get clips;/// Goes up with every clip that OBS saved.
 int get clipsSaved;/// Null while not live.
 int? get kbps; double? get dropped; List<StreamSceneModel> get scenes; List<StreamSourceModel> get sources;/// The microphone and the other sounds of the OBS mixer.
 VolumeChannelModel? get microphone; List<VolumeChannelModel> get audio; bool get timerEverywhere;
/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamModelCopyWith<StreamModel> get copyWith => _$StreamModelCopyWithImpl<StreamModel>(this as StreamModel, _$identity);

  /// Serializes this StreamModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamModel&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.live, live) || other.live == live)&&(identical(other.liveMs, liveMs) || other.liveMs == liveMs)&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.recordingMs, recordingMs) || other.recordingMs == recordingMs)&&(identical(other.clips, clips) || other.clips == clips)&&(identical(other.clipsSaved, clipsSaved) || other.clipsSaved == clipsSaved)&&(identical(other.kbps, kbps) || other.kbps == kbps)&&(identical(other.dropped, dropped) || other.dropped == dropped)&&const DeepCollectionEquality().equals(other.scenes, scenes)&&const DeepCollectionEquality().equals(other.sources, sources)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&const DeepCollectionEquality().equals(other.audio, audio)&&(identical(other.timerEverywhere, timerEverywhere) || other.timerEverywhere == timerEverywhere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phase,live,liveMs,recording,recordingMs,clips,clipsSaved,kbps,dropped,const DeepCollectionEquality().hash(scenes),const DeepCollectionEquality().hash(sources),microphone,const DeepCollectionEquality().hash(audio),timerEverywhere);

@override
String toString() {
  return 'StreamModel(phase: $phase, live: $live, liveMs: $liveMs, recording: $recording, recordingMs: $recordingMs, clips: $clips, clipsSaved: $clipsSaved, kbps: $kbps, dropped: $dropped, scenes: $scenes, sources: $sources, microphone: $microphone, audio: $audio, timerEverywhere: $timerEverywhere)';
}


}

/// @nodoc
abstract mixin class $StreamModelCopyWith<$Res>  {
  factory $StreamModelCopyWith(StreamModel value, $Res Function(StreamModel) _then) = _$StreamModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: StreamPhase.closed) StreamPhase phase, bool live, int liveMs, bool recording, int recordingMs, bool clips, int clipsSaved, int? kbps, double? dropped, List<StreamSceneModel> scenes, List<StreamSourceModel> sources, VolumeChannelModel? microphone, List<VolumeChannelModel> audio, bool timerEverywhere
});


$VolumeChannelModelCopyWith<$Res>? get microphone;

}
/// @nodoc
class _$StreamModelCopyWithImpl<$Res>
    implements $StreamModelCopyWith<$Res> {
  _$StreamModelCopyWithImpl(this._self, this._then);

  final StreamModel _self;
  final $Res Function(StreamModel) _then;

/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? live = null,Object? liveMs = null,Object? recording = null,Object? recordingMs = null,Object? clips = null,Object? clipsSaved = null,Object? kbps = freezed,Object? dropped = freezed,Object? scenes = null,Object? sources = null,Object? microphone = freezed,Object? audio = null,Object? timerEverywhere = null,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as StreamPhase,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as bool,liveMs: null == liveMs ? _self.liveMs : liveMs // ignore: cast_nullable_to_non_nullable
as int,recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as bool,recordingMs: null == recordingMs ? _self.recordingMs : recordingMs // ignore: cast_nullable_to_non_nullable
as int,clips: null == clips ? _self.clips : clips // ignore: cast_nullable_to_non_nullable
as bool,clipsSaved: null == clipsSaved ? _self.clipsSaved : clipsSaved // ignore: cast_nullable_to_non_nullable
as int,kbps: freezed == kbps ? _self.kbps : kbps // ignore: cast_nullable_to_non_nullable
as int?,dropped: freezed == dropped ? _self.dropped : dropped // ignore: cast_nullable_to_non_nullable
as double?,scenes: null == scenes ? _self.scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<StreamSceneModel>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<StreamSourceModel>,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel?,audio: null == audio ? _self.audio : audio // ignore: cast_nullable_to_non_nullable
as List<VolumeChannelModel>,timerEverywhere: null == timerEverywhere ? _self.timerEverywhere : timerEverywhere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res>? get microphone {
    if (_self.microphone == null) {
    return null;
  }

  return $VolumeChannelModelCopyWith<$Res>(_self.microphone!, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}
}


/// Adds pattern-matching-related methods to [StreamModel].
extension StreamModelPatterns on StreamModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamModel value)  $default,){
final _that = this;
switch (_that) {
case _StreamModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamModel value)?  $default,){
final _that = this;
switch (_that) {
case _StreamModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: StreamPhase.closed)  StreamPhase phase,  bool live,  int liveMs,  bool recording,  int recordingMs,  bool clips,  int clipsSaved,  int? kbps,  double? dropped,  List<StreamSceneModel> scenes,  List<StreamSourceModel> sources,  VolumeChannelModel? microphone,  List<VolumeChannelModel> audio,  bool timerEverywhere)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamModel() when $default != null:
return $default(_that.phase,_that.live,_that.liveMs,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved,_that.kbps,_that.dropped,_that.scenes,_that.sources,_that.microphone,_that.audio,_that.timerEverywhere);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: StreamPhase.closed)  StreamPhase phase,  bool live,  int liveMs,  bool recording,  int recordingMs,  bool clips,  int clipsSaved,  int? kbps,  double? dropped,  List<StreamSceneModel> scenes,  List<StreamSourceModel> sources,  VolumeChannelModel? microphone,  List<VolumeChannelModel> audio,  bool timerEverywhere)  $default,) {final _that = this;
switch (_that) {
case _StreamModel():
return $default(_that.phase,_that.live,_that.liveMs,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved,_that.kbps,_that.dropped,_that.scenes,_that.sources,_that.microphone,_that.audio,_that.timerEverywhere);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: StreamPhase.closed)  StreamPhase phase,  bool live,  int liveMs,  bool recording,  int recordingMs,  bool clips,  int clipsSaved,  int? kbps,  double? dropped,  List<StreamSceneModel> scenes,  List<StreamSourceModel> sources,  VolumeChannelModel? microphone,  List<VolumeChannelModel> audio,  bool timerEverywhere)?  $default,) {final _that = this;
switch (_that) {
case _StreamModel() when $default != null:
return $default(_that.phase,_that.live,_that.liveMs,_that.recording,_that.recordingMs,_that.clips,_that.clipsSaved,_that.kbps,_that.dropped,_that.scenes,_that.sources,_that.microphone,_that.audio,_that.timerEverywhere);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamModel implements StreamModel {
  const _StreamModel({@JsonKey(unknownEnumValue: StreamPhase.closed) required this.phase, this.live = false, this.liveMs = 0, this.recording = false, this.recordingMs = 0, this.clips = false, this.clipsSaved = 0, this.kbps, this.dropped, final  List<StreamSceneModel> scenes = const <StreamSceneModel>[], final  List<StreamSourceModel> sources = const <StreamSourceModel>[], this.microphone, final  List<VolumeChannelModel> audio = const <VolumeChannelModel>[], this.timerEverywhere = true}): _scenes = scenes,_sources = sources,_audio = audio;
  factory _StreamModel.fromJson(Map<String, dynamic> json) => _$StreamModelFromJson(json);

@override@JsonKey(unknownEnumValue: StreamPhase.closed) final  StreamPhase phase;
@override@JsonKey() final  bool live;
@override@JsonKey() final  int liveMs;
@override@JsonKey() final  bool recording;
@override@JsonKey() final  int recordingMs;
/// Whether the replay buffer runs, so that a clip can be saved.
@override@JsonKey() final  bool clips;
/// Goes up with every clip that OBS saved.
@override@JsonKey() final  int clipsSaved;
/// Null while not live.
@override final  int? kbps;
@override final  double? dropped;
 final  List<StreamSceneModel> _scenes;
@override@JsonKey() List<StreamSceneModel> get scenes {
  if (_scenes is EqualUnmodifiableListView) return _scenes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scenes);
}

 final  List<StreamSourceModel> _sources;
@override@JsonKey() List<StreamSourceModel> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

/// The microphone and the other sounds of the OBS mixer.
@override final  VolumeChannelModel? microphone;
 final  List<VolumeChannelModel> _audio;
@override@JsonKey() List<VolumeChannelModel> get audio {
  if (_audio is EqualUnmodifiableListView) return _audio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_audio);
}

@override@JsonKey() final  bool timerEverywhere;

/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamModelCopyWith<_StreamModel> get copyWith => __$StreamModelCopyWithImpl<_StreamModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamModel&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.live, live) || other.live == live)&&(identical(other.liveMs, liveMs) || other.liveMs == liveMs)&&(identical(other.recording, recording) || other.recording == recording)&&(identical(other.recordingMs, recordingMs) || other.recordingMs == recordingMs)&&(identical(other.clips, clips) || other.clips == clips)&&(identical(other.clipsSaved, clipsSaved) || other.clipsSaved == clipsSaved)&&(identical(other.kbps, kbps) || other.kbps == kbps)&&(identical(other.dropped, dropped) || other.dropped == dropped)&&const DeepCollectionEquality().equals(other._scenes, _scenes)&&const DeepCollectionEquality().equals(other._sources, _sources)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&const DeepCollectionEquality().equals(other._audio, _audio)&&(identical(other.timerEverywhere, timerEverywhere) || other.timerEverywhere == timerEverywhere));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phase,live,liveMs,recording,recordingMs,clips,clipsSaved,kbps,dropped,const DeepCollectionEquality().hash(_scenes),const DeepCollectionEquality().hash(_sources),microphone,const DeepCollectionEquality().hash(_audio),timerEverywhere);

@override
String toString() {
  return 'StreamModel(phase: $phase, live: $live, liveMs: $liveMs, recording: $recording, recordingMs: $recordingMs, clips: $clips, clipsSaved: $clipsSaved, kbps: $kbps, dropped: $dropped, scenes: $scenes, sources: $sources, microphone: $microphone, audio: $audio, timerEverywhere: $timerEverywhere)';
}


}

/// @nodoc
abstract mixin class _$StreamModelCopyWith<$Res> implements $StreamModelCopyWith<$Res> {
  factory _$StreamModelCopyWith(_StreamModel value, $Res Function(_StreamModel) _then) = __$StreamModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: StreamPhase.closed) StreamPhase phase, bool live, int liveMs, bool recording, int recordingMs, bool clips, int clipsSaved, int? kbps, double? dropped, List<StreamSceneModel> scenes, List<StreamSourceModel> sources, VolumeChannelModel? microphone, List<VolumeChannelModel> audio, bool timerEverywhere
});


@override $VolumeChannelModelCopyWith<$Res>? get microphone;

}
/// @nodoc
class __$StreamModelCopyWithImpl<$Res>
    implements _$StreamModelCopyWith<$Res> {
  __$StreamModelCopyWithImpl(this._self, this._then);

  final _StreamModel _self;
  final $Res Function(_StreamModel) _then;

/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? live = null,Object? liveMs = null,Object? recording = null,Object? recordingMs = null,Object? clips = null,Object? clipsSaved = null,Object? kbps = freezed,Object? dropped = freezed,Object? scenes = null,Object? sources = null,Object? microphone = freezed,Object? audio = null,Object? timerEverywhere = null,}) {
  return _then(_StreamModel(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as StreamPhase,live: null == live ? _self.live : live // ignore: cast_nullable_to_non_nullable
as bool,liveMs: null == liveMs ? _self.liveMs : liveMs // ignore: cast_nullable_to_non_nullable
as int,recording: null == recording ? _self.recording : recording // ignore: cast_nullable_to_non_nullable
as bool,recordingMs: null == recordingMs ? _self.recordingMs : recordingMs // ignore: cast_nullable_to_non_nullable
as int,clips: null == clips ? _self.clips : clips // ignore: cast_nullable_to_non_nullable
as bool,clipsSaved: null == clipsSaved ? _self.clipsSaved : clipsSaved // ignore: cast_nullable_to_non_nullable
as int,kbps: freezed == kbps ? _self.kbps : kbps // ignore: cast_nullable_to_non_nullable
as int?,dropped: freezed == dropped ? _self.dropped : dropped // ignore: cast_nullable_to_non_nullable
as double?,scenes: null == scenes ? _self._scenes : scenes // ignore: cast_nullable_to_non_nullable
as List<StreamSceneModel>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<StreamSourceModel>,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel?,audio: null == audio ? _self._audio : audio // ignore: cast_nullable_to_non_nullable
as List<VolumeChannelModel>,timerEverywhere: null == timerEverywhere ? _self.timerEverywhere : timerEverywhere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of StreamModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res>? get microphone {
    if (_self.microphone == null) {
    return null;
  }

  return $VolumeChannelModelCopyWith<$Res>(_self.microphone!, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}
}


/// @nodoc
mixin _$StreamSceneModel {

 int get id; String get name;@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon get icon; int get color; bool get active;
/// Create a copy of StreamSceneModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamSceneModelCopyWith<StreamSceneModel> get copyWith => _$StreamSceneModelCopyWithImpl<StreamSceneModel>(this as StreamSceneModel, _$identity);

  /// Serializes this StreamSceneModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSceneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,active);

@override
String toString() {
  return 'StreamSceneModel(id: $id, name: $name, icon: $icon, color: $color, active: $active)';
}


}

/// @nodoc
abstract mixin class $StreamSceneModelCopyWith<$Res>  {
  factory $StreamSceneModelCopyWith(StreamSceneModel value, $Res Function(StreamSceneModel) _then) = _$StreamSceneModelCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool active
});




}
/// @nodoc
class _$StreamSceneModelCopyWithImpl<$Res>
    implements $StreamSceneModelCopyWith<$Res> {
  _$StreamSceneModelCopyWithImpl(this._self, this._then);

  final StreamSceneModel _self;
  final $Res Function(StreamSceneModel) _then;

/// Create a copy of StreamSceneModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamSceneModel].
extension StreamSceneModelPatterns on StreamSceneModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamSceneModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamSceneModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamSceneModel value)  $default,){
final _that = this;
switch (_that) {
case _StreamSceneModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamSceneModel value)?  $default,){
final _that = this;
switch (_that) {
case _StreamSceneModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamSceneModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool active)  $default,) {final _that = this;
switch (_that) {
case _StreamSceneModel():
return $default(_that.id,_that.name,_that.icon,_that.color,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _StreamSceneModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamSceneModel implements StreamSceneModel {
  const _StreamSceneModel({required this.id, required this.name, @JsonKey(unknownEnumValue: SceneIcon.star) required this.icon, required this.color, required this.active});
  factory _StreamSceneModel.fromJson(Map<String, dynamic> json) => _$StreamSceneModelFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(unknownEnumValue: SceneIcon.star) final  SceneIcon icon;
@override final  int color;
@override final  bool active;

/// Create a copy of StreamSceneModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamSceneModelCopyWith<_StreamSceneModel> get copyWith => __$StreamSceneModelCopyWithImpl<_StreamSceneModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamSceneModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamSceneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,active);

@override
String toString() {
  return 'StreamSceneModel(id: $id, name: $name, icon: $icon, color: $color, active: $active)';
}


}

/// @nodoc
abstract mixin class _$StreamSceneModelCopyWith<$Res> implements $StreamSceneModelCopyWith<$Res> {
  factory _$StreamSceneModelCopyWith(_StreamSceneModel value, $Res Function(_StreamSceneModel) _then) = __$StreamSceneModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool active
});




}
/// @nodoc
class __$StreamSceneModelCopyWithImpl<$Res>
    implements _$StreamSceneModelCopyWith<$Res> {
  __$StreamSceneModelCopyWithImpl(this._self, this._then);

  final _StreamSceneModel _self;
  final $Res Function(_StreamSceneModel) _then;

/// Create a copy of StreamSceneModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? active = null,}) {
  return _then(_StreamSceneModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$StreamSourceModel {

 int get id; String get name;@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon get icon; int get color; bool get on;
/// Create a copy of StreamSourceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamSourceModelCopyWith<StreamSourceModel> get copyWith => _$StreamSourceModelCopyWithImpl<StreamSourceModel>(this as StreamSourceModel, _$identity);

  /// Serializes this StreamSourceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSourceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.on, on) || other.on == on));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,on);

@override
String toString() {
  return 'StreamSourceModel(id: $id, name: $name, icon: $icon, color: $color, on: $on)';
}


}

/// @nodoc
abstract mixin class $StreamSourceModelCopyWith<$Res>  {
  factory $StreamSourceModelCopyWith(StreamSourceModel value, $Res Function(StreamSourceModel) _then) = _$StreamSourceModelCopyWithImpl;
@useResult
$Res call({
 int id, String name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool on
});




}
/// @nodoc
class _$StreamSourceModelCopyWithImpl<$Res>
    implements $StreamSourceModelCopyWith<$Res> {
  _$StreamSourceModelCopyWithImpl(this._self, this._then);

  final StreamSourceModel _self;
  final $Res Function(StreamSourceModel) _then;

/// Create a copy of StreamSourceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? on = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StreamSourceModel].
extension StreamSourceModelPatterns on StreamSourceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StreamSourceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StreamSourceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StreamSourceModel value)  $default,){
final _that = this;
switch (_that) {
case _StreamSourceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StreamSourceModel value)?  $default,){
final _that = this;
switch (_that) {
case _StreamSourceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool on)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StreamSourceModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.on);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool on)  $default,) {final _that = this;
switch (_that) {
case _StreamSourceModel():
return $default(_that.id,_that.name,_that.icon,_that.color,_that.on);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name, @JsonKey(unknownEnumValue: SceneIcon.star)  SceneIcon icon,  int color,  bool on)?  $default,) {final _that = this;
switch (_that) {
case _StreamSourceModel() when $default != null:
return $default(_that.id,_that.name,_that.icon,_that.color,_that.on);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StreamSourceModel implements StreamSourceModel {
  const _StreamSourceModel({required this.id, required this.name, @JsonKey(unknownEnumValue: SceneIcon.star) required this.icon, required this.color, required this.on});
  factory _StreamSourceModel.fromJson(Map<String, dynamic> json) => _$StreamSourceModelFromJson(json);

@override final  int id;
@override final  String name;
@override@JsonKey(unknownEnumValue: SceneIcon.star) final  SceneIcon icon;
@override final  int color;
@override final  bool on;

/// Create a copy of StreamSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StreamSourceModelCopyWith<_StreamSourceModel> get copyWith => __$StreamSourceModelCopyWithImpl<_StreamSourceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StreamSourceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StreamSourceModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color)&&(identical(other.on, on) || other.on == on));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,icon,color,on);

@override
String toString() {
  return 'StreamSourceModel(id: $id, name: $name, icon: $icon, color: $color, on: $on)';
}


}

/// @nodoc
abstract mixin class _$StreamSourceModelCopyWith<$Res> implements $StreamSourceModelCopyWith<$Res> {
  factory _$StreamSourceModelCopyWith(_StreamSourceModel value, $Res Function(_StreamSourceModel) _then) = __$StreamSourceModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name,@JsonKey(unknownEnumValue: SceneIcon.star) SceneIcon icon, int color, bool on
});




}
/// @nodoc
class __$StreamSourceModelCopyWithImpl<$Res>
    implements _$StreamSourceModelCopyWith<$Res> {
  __$StreamSourceModelCopyWithImpl(this._self, this._then);

  final _StreamSourceModel _self;
  final $Res Function(_StreamSourceModel) _then;

/// Create a copy of StreamSourceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? icon = null,Object? color = null,Object? on = null,}) {
  return _then(_StreamSourceModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$StreamCommand {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamCommand);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamCommand()';
}


}

/// @nodoc
class $StreamCommandCopyWith<$Res>  {
$StreamCommandCopyWith(StreamCommand _, $Res Function(StreamCommand) __);
}


/// Adds pattern-matching-related methods to [StreamCommand].
extension StreamCommandPatterns on StreamCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SelectScene value)?  scene,TResult Function( SetStreaming value)?  streaming,TResult Function( SetRecording value)?  recording,TResult Function( SaveClip value)?  clip,TResult Function( SetSource value)?  source,TResult Function( SetStreamLevel value)?  level,TResult Function( SetStreamMuted value)?  muted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SelectScene() when scene != null:
return scene(_that);case SetStreaming() when streaming != null:
return streaming(_that);case SetRecording() when recording != null:
return recording(_that);case SaveClip() when clip != null:
return clip(_that);case SetSource() when source != null:
return source(_that);case SetStreamLevel() when level != null:
return level(_that);case SetStreamMuted() when muted != null:
return muted(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SelectScene value)  scene,required TResult Function( SetStreaming value)  streaming,required TResult Function( SetRecording value)  recording,required TResult Function( SaveClip value)  clip,required TResult Function( SetSource value)  source,required TResult Function( SetStreamLevel value)  level,required TResult Function( SetStreamMuted value)  muted,}){
final _that = this;
switch (_that) {
case SelectScene():
return scene(_that);case SetStreaming():
return streaming(_that);case SetRecording():
return recording(_that);case SaveClip():
return clip(_that);case SetSource():
return source(_that);case SetStreamLevel():
return level(_that);case SetStreamMuted():
return muted(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SelectScene value)?  scene,TResult? Function( SetStreaming value)?  streaming,TResult? Function( SetRecording value)?  recording,TResult? Function( SaveClip value)?  clip,TResult? Function( SetSource value)?  source,TResult? Function( SetStreamLevel value)?  level,TResult? Function( SetStreamMuted value)?  muted,}){
final _that = this;
switch (_that) {
case SelectScene() when scene != null:
return scene(_that);case SetStreaming() when streaming != null:
return streaming(_that);case SetRecording() when recording != null:
return recording(_that);case SaveClip() when clip != null:
return clip(_that);case SetSource() when source != null:
return source(_that);case SetStreamLevel() when level != null:
return level(_that);case SetStreamMuted() when muted != null:
return muted(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id)?  scene,TResult Function( bool on)?  streaming,TResult Function( bool on)?  recording,TResult Function()?  clip,TResult Function( int id,  bool on)?  source,TResult Function( int id,  int level)?  level,TResult Function( int id,  bool muted)?  muted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SelectScene() when scene != null:
return scene(_that.id);case SetStreaming() when streaming != null:
return streaming(_that.on);case SetRecording() when recording != null:
return recording(_that.on);case SaveClip() when clip != null:
return clip();case SetSource() when source != null:
return source(_that.id,_that.on);case SetStreamLevel() when level != null:
return level(_that.id,_that.level);case SetStreamMuted() when muted != null:
return muted(_that.id,_that.muted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id)  scene,required TResult Function( bool on)  streaming,required TResult Function( bool on)  recording,required TResult Function()  clip,required TResult Function( int id,  bool on)  source,required TResult Function( int id,  int level)  level,required TResult Function( int id,  bool muted)  muted,}) {final _that = this;
switch (_that) {
case SelectScene():
return scene(_that.id);case SetStreaming():
return streaming(_that.on);case SetRecording():
return recording(_that.on);case SaveClip():
return clip();case SetSource():
return source(_that.id,_that.on);case SetStreamLevel():
return level(_that.id,_that.level);case SetStreamMuted():
return muted(_that.id,_that.muted);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id)?  scene,TResult? Function( bool on)?  streaming,TResult? Function( bool on)?  recording,TResult? Function()?  clip,TResult? Function( int id,  bool on)?  source,TResult? Function( int id,  int level)?  level,TResult? Function( int id,  bool muted)?  muted,}) {final _that = this;
switch (_that) {
case SelectScene() when scene != null:
return scene(_that.id);case SetStreaming() when streaming != null:
return streaming(_that.on);case SetRecording() when recording != null:
return recording(_that.on);case SaveClip() when clip != null:
return clip();case SetSource() when source != null:
return source(_that.id,_that.on);case SetStreamLevel() when level != null:
return level(_that.id,_that.level);case SetStreamMuted() when muted != null:
return muted(_that.id,_that.muted);case _:
  return null;

}
}

}

/// @nodoc


class SelectScene implements StreamCommand {
  const SelectScene(this.id);
  

 final  int id;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelectSceneCopyWith<SelectScene> get copyWith => _$SelectSceneCopyWithImpl<SelectScene>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SelectScene&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'StreamCommand.scene(id: $id)';
}


}

/// @nodoc
abstract mixin class $SelectSceneCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SelectSceneCopyWith(SelectScene value, $Res Function(SelectScene) _then) = _$SelectSceneCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$SelectSceneCopyWithImpl<$Res>
    implements $SelectSceneCopyWith<$Res> {
  _$SelectSceneCopyWithImpl(this._self, this._then);

  final SelectScene _self;
  final $Res Function(SelectScene) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(SelectScene(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SetStreaming implements StreamCommand {
  const SetStreaming({required this.on});
  

 final  bool on;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetStreamingCopyWith<SetStreaming> get copyWith => _$SetStreamingCopyWithImpl<SetStreaming>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetStreaming&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'StreamCommand.streaming(on: $on)';
}


}

/// @nodoc
abstract mixin class $SetStreamingCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SetStreamingCopyWith(SetStreaming value, $Res Function(SetStreaming) _then) = _$SetStreamingCopyWithImpl;
@useResult
$Res call({
 bool on
});




}
/// @nodoc
class _$SetStreamingCopyWithImpl<$Res>
    implements $SetStreamingCopyWith<$Res> {
  _$SetStreamingCopyWithImpl(this._self, this._then);

  final SetStreaming _self;
  final $Res Function(SetStreaming) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? on = null,}) {
  return _then(SetStreaming(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SetRecording implements StreamCommand {
  const SetRecording({required this.on});
  

 final  bool on;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetRecordingCopyWith<SetRecording> get copyWith => _$SetRecordingCopyWithImpl<SetRecording>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetRecording&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode => Object.hash(runtimeType,on);

@override
String toString() {
  return 'StreamCommand.recording(on: $on)';
}


}

/// @nodoc
abstract mixin class $SetRecordingCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SetRecordingCopyWith(SetRecording value, $Res Function(SetRecording) _then) = _$SetRecordingCopyWithImpl;
@useResult
$Res call({
 bool on
});




}
/// @nodoc
class _$SetRecordingCopyWithImpl<$Res>
    implements $SetRecordingCopyWith<$Res> {
  _$SetRecordingCopyWithImpl(this._self, this._then);

  final SetRecording _self;
  final $Res Function(SetRecording) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? on = null,}) {
  return _then(SetRecording(
on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SaveClip implements StreamCommand {
  const SaveClip();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveClip);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamCommand.clip()';
}


}




/// @nodoc


class SetSource implements StreamCommand {
  const SetSource(this.id, {required this.on});
  

 final  int id;
 final  bool on;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetSourceCopyWith<SetSource> get copyWith => _$SetSourceCopyWithImpl<SetSource>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetSource&&(identical(other.id, id) || other.id == id)&&(identical(other.on, on) || other.on == on));
}


@override
int get hashCode => Object.hash(runtimeType,id,on);

@override
String toString() {
  return 'StreamCommand.source(id: $id, on: $on)';
}


}

/// @nodoc
abstract mixin class $SetSourceCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SetSourceCopyWith(SetSource value, $Res Function(SetSource) _then) = _$SetSourceCopyWithImpl;
@useResult
$Res call({
 int id, bool on
});




}
/// @nodoc
class _$SetSourceCopyWithImpl<$Res>
    implements $SetSourceCopyWith<$Res> {
  _$SetSourceCopyWithImpl(this._self, this._then);

  final SetSource _self;
  final $Res Function(SetSource) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? on = null,}) {
  return _then(SetSource(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,on: null == on ? _self.on : on // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SetStreamLevel implements StreamCommand {
  const SetStreamLevel(this.id, this.level);
  

 final  int id;
 final  int level;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetStreamLevelCopyWith<SetStreamLevel> get copyWith => _$SetStreamLevelCopyWithImpl<SetStreamLevel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetStreamLevel&&(identical(other.id, id) || other.id == id)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,id,level);

@override
String toString() {
  return 'StreamCommand.level(id: $id, level: $level)';
}


}

/// @nodoc
abstract mixin class $SetStreamLevelCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SetStreamLevelCopyWith(SetStreamLevel value, $Res Function(SetStreamLevel) _then) = _$SetStreamLevelCopyWithImpl;
@useResult
$Res call({
 int id, int level
});




}
/// @nodoc
class _$SetStreamLevelCopyWithImpl<$Res>
    implements $SetStreamLevelCopyWith<$Res> {
  _$SetStreamLevelCopyWithImpl(this._self, this._then);

  final SetStreamLevel _self;
  final $Res Function(SetStreamLevel) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? level = null,}) {
  return _then(SetStreamLevel(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SetStreamMuted implements StreamCommand {
  const SetStreamMuted(this.id, {required this.muted});
  

 final  int id;
 final  bool muted;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetStreamMutedCopyWith<SetStreamMuted> get copyWith => _$SetStreamMutedCopyWithImpl<SetStreamMuted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetStreamMuted&&(identical(other.id, id) || other.id == id)&&(identical(other.muted, muted) || other.muted == muted));
}


@override
int get hashCode => Object.hash(runtimeType,id,muted);

@override
String toString() {
  return 'StreamCommand.muted(id: $id, muted: $muted)';
}


}

/// @nodoc
abstract mixin class $SetStreamMutedCopyWith<$Res> implements $StreamCommandCopyWith<$Res> {
  factory $SetStreamMutedCopyWith(SetStreamMuted value, $Res Function(SetStreamMuted) _then) = _$SetStreamMutedCopyWithImpl;
@useResult
$Res call({
 int id, bool muted
});




}
/// @nodoc
class _$SetStreamMutedCopyWithImpl<$Res>
    implements $SetStreamMutedCopyWith<$Res> {
  _$SetStreamMutedCopyWithImpl(this._self, this._then);

  final SetStreamMuted _self;
  final $Res Function(SetStreamMuted) _then;

/// Create a copy of StreamCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? muted = null,}) {
  return _then(SetStreamMuted(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
