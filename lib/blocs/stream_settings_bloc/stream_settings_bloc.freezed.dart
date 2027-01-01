// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StreamSettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsEvent()';
}


}

/// @nodoc
class $StreamSettingsEventCopyWith<$Res>  {
$StreamSettingsEventCopyWith(StreamSettingsEvent _, $Res Function(StreamSettingsEvent) __);
}


/// Adds pattern-matching-related methods to [StreamSettingsEvent].
extension StreamSettingsEventPatterns on StreamSettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StreamSettingsStarted value)?  started,TResult Function( ObsPasswordSubmitted value)?  passwordSubmitted,TResult Function( ObsDisconnected value)?  disconnected,TResult Function( ObsScenesFound value)?  scenesFound,TResult Function( ObsSceneMoved value)?  sceneMoved,TResult Function( ObsSceneShown value)?  sceneShown,TResult Function( ObsSceneEdited value)?  sceneEdited,TResult Function( ObsSourceChosen value)?  sourceChosen,TResult Function( ObsTimerToggled value)?  timerToggled,TResult Function( ObsRefreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StreamSettingsStarted() when started != null:
return started(_that);case ObsPasswordSubmitted() when passwordSubmitted != null:
return passwordSubmitted(_that);case ObsDisconnected() when disconnected != null:
return disconnected(_that);case ObsScenesFound() when scenesFound != null:
return scenesFound(_that);case ObsSceneMoved() when sceneMoved != null:
return sceneMoved(_that);case ObsSceneShown() when sceneShown != null:
return sceneShown(_that);case ObsSceneEdited() when sceneEdited != null:
return sceneEdited(_that);case ObsSourceChosen() when sourceChosen != null:
return sourceChosen(_that);case ObsTimerToggled() when timerToggled != null:
return timerToggled(_that);case ObsRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StreamSettingsStarted value)  started,required TResult Function( ObsPasswordSubmitted value)  passwordSubmitted,required TResult Function( ObsDisconnected value)  disconnected,required TResult Function( ObsScenesFound value)  scenesFound,required TResult Function( ObsSceneMoved value)  sceneMoved,required TResult Function( ObsSceneShown value)  sceneShown,required TResult Function( ObsSceneEdited value)  sceneEdited,required TResult Function( ObsSourceChosen value)  sourceChosen,required TResult Function( ObsTimerToggled value)  timerToggled,required TResult Function( ObsRefreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case StreamSettingsStarted():
return started(_that);case ObsPasswordSubmitted():
return passwordSubmitted(_that);case ObsDisconnected():
return disconnected(_that);case ObsScenesFound():
return scenesFound(_that);case ObsSceneMoved():
return sceneMoved(_that);case ObsSceneShown():
return sceneShown(_that);case ObsSceneEdited():
return sceneEdited(_that);case ObsSourceChosen():
return sourceChosen(_that);case ObsTimerToggled():
return timerToggled(_that);case ObsRefreshed():
return refreshed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StreamSettingsStarted value)?  started,TResult? Function( ObsPasswordSubmitted value)?  passwordSubmitted,TResult? Function( ObsDisconnected value)?  disconnected,TResult? Function( ObsScenesFound value)?  scenesFound,TResult? Function( ObsSceneMoved value)?  sceneMoved,TResult? Function( ObsSceneShown value)?  sceneShown,TResult? Function( ObsSceneEdited value)?  sceneEdited,TResult? Function( ObsSourceChosen value)?  sourceChosen,TResult? Function( ObsTimerToggled value)?  timerToggled,TResult? Function( ObsRefreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case StreamSettingsStarted() when started != null:
return started(_that);case ObsPasswordSubmitted() when passwordSubmitted != null:
return passwordSubmitted(_that);case ObsDisconnected() when disconnected != null:
return disconnected(_that);case ObsScenesFound() when scenesFound != null:
return scenesFound(_that);case ObsSceneMoved() when sceneMoved != null:
return sceneMoved(_that);case ObsSceneShown() when sceneShown != null:
return sceneShown(_that);case ObsSceneEdited() when sceneEdited != null:
return sceneEdited(_that);case ObsSourceChosen() when sourceChosen != null:
return sourceChosen(_that);case ObsTimerToggled() when timerToggled != null:
return timerToggled(_that);case ObsRefreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String password)?  passwordSubmitted,TResult Function()?  disconnected,TResult Function()?  scenesFound,TResult Function( int from,  int to)?  sceneMoved,TResult Function( String key,  bool shown)?  sceneShown,TResult Function( String key,  String? name,  SceneIcon icon,  int color)?  sceneEdited,TResult Function( String key,  bool chosen)?  sourceChosen,TResult Function( bool enabled)?  timerToggled,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StreamSettingsStarted() when started != null:
return started();case ObsPasswordSubmitted() when passwordSubmitted != null:
return passwordSubmitted(_that.password);case ObsDisconnected() when disconnected != null:
return disconnected();case ObsScenesFound() when scenesFound != null:
return scenesFound();case ObsSceneMoved() when sceneMoved != null:
return sceneMoved(_that.from,_that.to);case ObsSceneShown() when sceneShown != null:
return sceneShown(_that.key,_that.shown);case ObsSceneEdited() when sceneEdited != null:
return sceneEdited(_that.key,_that.name,_that.icon,_that.color);case ObsSourceChosen() when sourceChosen != null:
return sourceChosen(_that.key,_that.chosen);case ObsTimerToggled() when timerToggled != null:
return timerToggled(_that.enabled);case ObsRefreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String password)  passwordSubmitted,required TResult Function()  disconnected,required TResult Function()  scenesFound,required TResult Function( int from,  int to)  sceneMoved,required TResult Function( String key,  bool shown)  sceneShown,required TResult Function( String key,  String? name,  SceneIcon icon,  int color)  sceneEdited,required TResult Function( String key,  bool chosen)  sourceChosen,required TResult Function( bool enabled)  timerToggled,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case StreamSettingsStarted():
return started();case ObsPasswordSubmitted():
return passwordSubmitted(_that.password);case ObsDisconnected():
return disconnected();case ObsScenesFound():
return scenesFound();case ObsSceneMoved():
return sceneMoved(_that.from,_that.to);case ObsSceneShown():
return sceneShown(_that.key,_that.shown);case ObsSceneEdited():
return sceneEdited(_that.key,_that.name,_that.icon,_that.color);case ObsSourceChosen():
return sourceChosen(_that.key,_that.chosen);case ObsTimerToggled():
return timerToggled(_that.enabled);case ObsRefreshed():
return refreshed();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String password)?  passwordSubmitted,TResult? Function()?  disconnected,TResult? Function()?  scenesFound,TResult? Function( int from,  int to)?  sceneMoved,TResult? Function( String key,  bool shown)?  sceneShown,TResult? Function( String key,  String? name,  SceneIcon icon,  int color)?  sceneEdited,TResult? Function( String key,  bool chosen)?  sourceChosen,TResult? Function( bool enabled)?  timerToggled,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case StreamSettingsStarted() when started != null:
return started();case ObsPasswordSubmitted() when passwordSubmitted != null:
return passwordSubmitted(_that.password);case ObsDisconnected() when disconnected != null:
return disconnected();case ObsScenesFound() when scenesFound != null:
return scenesFound();case ObsSceneMoved() when sceneMoved != null:
return sceneMoved(_that.from,_that.to);case ObsSceneShown() when sceneShown != null:
return sceneShown(_that.key,_that.shown);case ObsSceneEdited() when sceneEdited != null:
return sceneEdited(_that.key,_that.name,_that.icon,_that.color);case ObsSourceChosen() when sourceChosen != null:
return sourceChosen(_that.key,_that.chosen);case ObsTimerToggled() when timerToggled != null:
return timerToggled(_that.enabled);case ObsRefreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class StreamSettingsStarted implements StreamSettingsEvent {
  const StreamSettingsStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsEvent.started()';
}


}




/// @nodoc


class ObsPasswordSubmitted implements StreamSettingsEvent {
  const ObsPasswordSubmitted({required this.password});
  

 final  String password;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsPasswordSubmittedCopyWith<ObsPasswordSubmitted> get copyWith => _$ObsPasswordSubmittedCopyWithImpl<ObsPasswordSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsPasswordSubmitted&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'StreamSettingsEvent.passwordSubmitted(password: $password)';
}


}

/// @nodoc
abstract mixin class $ObsPasswordSubmittedCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsPasswordSubmittedCopyWith(ObsPasswordSubmitted value, $Res Function(ObsPasswordSubmitted) _then) = _$ObsPasswordSubmittedCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class _$ObsPasswordSubmittedCopyWithImpl<$Res>
    implements $ObsPasswordSubmittedCopyWith<$Res> {
  _$ObsPasswordSubmittedCopyWithImpl(this._self, this._then);

  final ObsPasswordSubmitted _self;
  final $Res Function(ObsPasswordSubmitted) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(ObsPasswordSubmitted(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ObsDisconnected implements StreamSettingsEvent {
  const ObsDisconnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsDisconnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsEvent.disconnected()';
}


}




/// @nodoc


class ObsScenesFound implements StreamSettingsEvent {
  const ObsScenesFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsScenesFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsEvent.scenesFound()';
}


}




/// @nodoc


class ObsSceneMoved implements StreamSettingsEvent {
  const ObsSceneMoved({required this.from, required this.to});
  

 final  int from;
 final  int to;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSceneMovedCopyWith<ObsSceneMoved> get copyWith => _$ObsSceneMovedCopyWithImpl<ObsSceneMoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSceneMoved&&(identical(other.from, from) || other.from == from)&&(identical(other.to, to) || other.to == to));
}


@override
int get hashCode => Object.hash(runtimeType,from,to);

@override
String toString() {
  return 'StreamSettingsEvent.sceneMoved(from: $from, to: $to)';
}


}

/// @nodoc
abstract mixin class $ObsSceneMovedCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsSceneMovedCopyWith(ObsSceneMoved value, $Res Function(ObsSceneMoved) _then) = _$ObsSceneMovedCopyWithImpl;
@useResult
$Res call({
 int from, int to
});




}
/// @nodoc
class _$ObsSceneMovedCopyWithImpl<$Res>
    implements $ObsSceneMovedCopyWith<$Res> {
  _$ObsSceneMovedCopyWithImpl(this._self, this._then);

  final ObsSceneMoved _self;
  final $Res Function(ObsSceneMoved) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? from = null,Object? to = null,}) {
  return _then(ObsSceneMoved(
from: null == from ? _self.from : from // ignore: cast_nullable_to_non_nullable
as int,to: null == to ? _self.to : to // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ObsSceneShown implements StreamSettingsEvent {
  const ObsSceneShown({required this.key, required this.shown});
  

 final  String key;
 final  bool shown;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSceneShownCopyWith<ObsSceneShown> get copyWith => _$ObsSceneShownCopyWithImpl<ObsSceneShown>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSceneShown&&(identical(other.key, key) || other.key == key)&&(identical(other.shown, shown) || other.shown == shown));
}


@override
int get hashCode => Object.hash(runtimeType,key,shown);

@override
String toString() {
  return 'StreamSettingsEvent.sceneShown(key: $key, shown: $shown)';
}


}

/// @nodoc
abstract mixin class $ObsSceneShownCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsSceneShownCopyWith(ObsSceneShown value, $Res Function(ObsSceneShown) _then) = _$ObsSceneShownCopyWithImpl;
@useResult
$Res call({
 String key, bool shown
});




}
/// @nodoc
class _$ObsSceneShownCopyWithImpl<$Res>
    implements $ObsSceneShownCopyWith<$Res> {
  _$ObsSceneShownCopyWithImpl(this._self, this._then);

  final ObsSceneShown _self;
  final $Res Function(ObsSceneShown) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? shown = null,}) {
  return _then(ObsSceneShown(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,shown: null == shown ? _self.shown : shown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ObsSceneEdited implements StreamSettingsEvent {
  const ObsSceneEdited({required this.key, this.name, required this.icon, required this.color});
  

 final  String key;
 final  String? name;
 final  SceneIcon icon;
 final  int color;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSceneEditedCopyWith<ObsSceneEdited> get copyWith => _$ObsSceneEditedCopyWithImpl<ObsSceneEdited>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSceneEdited&&(identical(other.key, key) || other.key == key)&&(identical(other.name, name) || other.name == name)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,key,name,icon,color);

@override
String toString() {
  return 'StreamSettingsEvent.sceneEdited(key: $key, name: $name, icon: $icon, color: $color)';
}


}

/// @nodoc
abstract mixin class $ObsSceneEditedCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsSceneEditedCopyWith(ObsSceneEdited value, $Res Function(ObsSceneEdited) _then) = _$ObsSceneEditedCopyWithImpl;
@useResult
$Res call({
 String key, String? name, SceneIcon icon, int color
});




}
/// @nodoc
class _$ObsSceneEditedCopyWithImpl<$Res>
    implements $ObsSceneEditedCopyWith<$Res> {
  _$ObsSceneEditedCopyWithImpl(this._self, this._then);

  final ObsSceneEdited _self;
  final $Res Function(ObsSceneEdited) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? name = freezed,Object? icon = null,Object? color = null,}) {
  return _then(ObsSceneEdited(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as SceneIcon,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ObsSourceChosen implements StreamSettingsEvent {
  const ObsSourceChosen({required this.key, required this.chosen});
  

 final  String key;
 final  bool chosen;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsSourceChosenCopyWith<ObsSourceChosen> get copyWith => _$ObsSourceChosenCopyWithImpl<ObsSourceChosen>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsSourceChosen&&(identical(other.key, key) || other.key == key)&&(identical(other.chosen, chosen) || other.chosen == chosen));
}


@override
int get hashCode => Object.hash(runtimeType,key,chosen);

@override
String toString() {
  return 'StreamSettingsEvent.sourceChosen(key: $key, chosen: $chosen)';
}


}

/// @nodoc
abstract mixin class $ObsSourceChosenCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsSourceChosenCopyWith(ObsSourceChosen value, $Res Function(ObsSourceChosen) _then) = _$ObsSourceChosenCopyWithImpl;
@useResult
$Res call({
 String key, bool chosen
});




}
/// @nodoc
class _$ObsSourceChosenCopyWithImpl<$Res>
    implements $ObsSourceChosenCopyWith<$Res> {
  _$ObsSourceChosenCopyWithImpl(this._self, this._then);

  final ObsSourceChosen _self;
  final $Res Function(ObsSourceChosen) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? chosen = null,}) {
  return _then(ObsSourceChosen(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,chosen: null == chosen ? _self.chosen : chosen // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ObsTimerToggled implements StreamSettingsEvent {
  const ObsTimerToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ObsTimerToggledCopyWith<ObsTimerToggled> get copyWith => _$ObsTimerToggledCopyWithImpl<ObsTimerToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsTimerToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'StreamSettingsEvent.timerToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $ObsTimerToggledCopyWith<$Res> implements $StreamSettingsEventCopyWith<$Res> {
  factory $ObsTimerToggledCopyWith(ObsTimerToggled value, $Res Function(ObsTimerToggled) _then) = _$ObsTimerToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$ObsTimerToggledCopyWithImpl<$Res>
    implements $ObsTimerToggledCopyWith<$Res> {
  _$ObsTimerToggledCopyWithImpl(this._self, this._then);

  final ObsTimerToggled _self;
  final $Res Function(ObsTimerToggled) _then;

/// Create a copy of StreamSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(ObsTimerToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ObsRefreshed implements StreamSettingsEvent {
  const ObsRefreshed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ObsRefreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsEvent.refreshed()';
}


}




/// @nodoc
mixin _$StreamSettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsState()';
}


}

/// @nodoc
class $StreamSettingsStateCopyWith<$Res>  {
$StreamSettingsStateCopyWith(StreamSettingsState _, $Res Function(StreamSettingsState) __);
}


/// Adds pattern-matching-related methods to [StreamSettingsState].
extension StreamSettingsStatePatterns on StreamSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StreamSettingsInitial value)?  initial,TResult Function( StreamSettingsLoading value)?  loading,TResult Function( StreamSettingsSuccess value)?  success,TResult Function( StreamSettingsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StreamSettingsInitial() when initial != null:
return initial(_that);case StreamSettingsLoading() when loading != null:
return loading(_that);case StreamSettingsSuccess() when success != null:
return success(_that);case StreamSettingsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StreamSettingsInitial value)  initial,required TResult Function( StreamSettingsLoading value)  loading,required TResult Function( StreamSettingsSuccess value)  success,required TResult Function( StreamSettingsError value)  error,}){
final _that = this;
switch (_that) {
case StreamSettingsInitial():
return initial(_that);case StreamSettingsLoading():
return loading(_that);case StreamSettingsSuccess():
return success(_that);case StreamSettingsError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StreamSettingsInitial value)?  initial,TResult? Function( StreamSettingsLoading value)?  loading,TResult? Function( StreamSettingsSuccess value)?  success,TResult? Function( StreamSettingsError value)?  error,}){
final _that = this;
switch (_that) {
case StreamSettingsInitial() when initial != null:
return initial(_that);case StreamSettingsLoading() when loading != null:
return loading(_that);case StreamSettingsSuccess() when success != null:
return success(_that);case StreamSettingsError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ObsModel obs,  ObsSettingsModel settings,  String? problem)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StreamSettingsInitial() when initial != null:
return initial();case StreamSettingsLoading() when loading != null:
return loading();case StreamSettingsSuccess() when success != null:
return success(_that.obs,_that.settings,_that.problem);case StreamSettingsError() when error != null:
return error(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ObsModel obs,  ObsSettingsModel settings,  String? problem)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case StreamSettingsInitial():
return initial();case StreamSettingsLoading():
return loading();case StreamSettingsSuccess():
return success(_that.obs,_that.settings,_that.problem);case StreamSettingsError():
return error(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ObsModel obs,  ObsSettingsModel settings,  String? problem)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case StreamSettingsInitial() when initial != null:
return initial();case StreamSettingsLoading() when loading != null:
return loading();case StreamSettingsSuccess() when success != null:
return success(_that.obs,_that.settings,_that.problem);case StreamSettingsError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class StreamSettingsInitial implements StreamSettingsState {
  const StreamSettingsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsState.initial()';
}


}




/// @nodoc


class StreamSettingsLoading implements StreamSettingsState {
  const StreamSettingsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StreamSettingsState.loading()';
}


}




/// @nodoc


class StreamSettingsSuccess implements StreamSettingsState {
  const StreamSettingsSuccess({required this.obs, required this.settings, this.problem});
  

 final  ObsModel obs;
 final  ObsSettingsModel settings;
 final  String? problem;

/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamSettingsSuccessCopyWith<StreamSettingsSuccess> get copyWith => _$StreamSettingsSuccessCopyWithImpl<StreamSettingsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsSuccess&&(identical(other.obs, obs) || other.obs == obs)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,obs,settings,problem);

@override
String toString() {
  return 'StreamSettingsState.success(obs: $obs, settings: $settings, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $StreamSettingsSuccessCopyWith<$Res> implements $StreamSettingsStateCopyWith<$Res> {
  factory $StreamSettingsSuccessCopyWith(StreamSettingsSuccess value, $Res Function(StreamSettingsSuccess) _then) = _$StreamSettingsSuccessCopyWithImpl;
@useResult
$Res call({
 ObsModel obs, ObsSettingsModel settings, String? problem
});


$ObsModelCopyWith<$Res> get obs;$ObsSettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$StreamSettingsSuccessCopyWithImpl<$Res>
    implements $StreamSettingsSuccessCopyWith<$Res> {
  _$StreamSettingsSuccessCopyWithImpl(this._self, this._then);

  final StreamSettingsSuccess _self;
  final $Res Function(StreamSettingsSuccess) _then;

/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? obs = null,Object? settings = null,Object? problem = freezed,}) {
  return _then(StreamSettingsSuccess(
obs: null == obs ? _self.obs : obs // ignore: cast_nullable_to_non_nullable
as ObsModel,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as ObsSettingsModel,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ObsModelCopyWith<$Res> get obs {
  
  return $ObsModelCopyWith<$Res>(_self.obs, (value) {
    return _then(_self.copyWith(obs: value));
  });
}/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ObsSettingsModelCopyWith<$Res> get settings {
  
  return $ObsSettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class StreamSettingsError implements StreamSettingsState {
  const StreamSettingsError({required this.error});
  

 final  String error;

/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamSettingsErrorCopyWith<StreamSettingsError> get copyWith => _$StreamSettingsErrorCopyWithImpl<StreamSettingsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamSettingsError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'StreamSettingsState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $StreamSettingsErrorCopyWith<$Res> implements $StreamSettingsStateCopyWith<$Res> {
  factory $StreamSettingsErrorCopyWith(StreamSettingsError value, $Res Function(StreamSettingsError) _then) = _$StreamSettingsErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$StreamSettingsErrorCopyWithImpl<$Res>
    implements $StreamSettingsErrorCopyWith<$Res> {
  _$StreamSettingsErrorCopyWithImpl(this._self, this._then);

  final StreamSettingsError _self;
  final $Res Function(StreamSettingsError) _then;

/// Create a copy of StreamSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(StreamSettingsError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
