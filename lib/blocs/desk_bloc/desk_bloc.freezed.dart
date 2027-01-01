// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeskEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskEvent()';
}


}

/// @nodoc
class $DeskEventCopyWith<$Res>  {
$DeskEventCopyWith(DeskEvent _, $Res Function(DeskEvent) __);
}


/// Adds pattern-matching-related methods to [DeskEvent].
extension DeskEventPatterns on DeskEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeskStarted value)?  started,TResult Function( DeskControlPressed value)?  controlPressed,TResult Function( DeskLevelChanged value)?  levelChanged,TResult Function( DeskMuteChanged value)?  muteChanged,TResult Function( DeskAppsWatched value)?  appsWatched,TResult Function( DeskStreamCommanded value)?  streamCommanded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeskStarted() when started != null:
return started(_that);case DeskControlPressed() when controlPressed != null:
return controlPressed(_that);case DeskLevelChanged() when levelChanged != null:
return levelChanged(_that);case DeskMuteChanged() when muteChanged != null:
return muteChanged(_that);case DeskAppsWatched() when appsWatched != null:
return appsWatched(_that);case DeskStreamCommanded() when streamCommanded != null:
return streamCommanded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeskStarted value)  started,required TResult Function( DeskControlPressed value)  controlPressed,required TResult Function( DeskLevelChanged value)  levelChanged,required TResult Function( DeskMuteChanged value)  muteChanged,required TResult Function( DeskAppsWatched value)  appsWatched,required TResult Function( DeskStreamCommanded value)  streamCommanded,}){
final _that = this;
switch (_that) {
case DeskStarted():
return started(_that);case DeskControlPressed():
return controlPressed(_that);case DeskLevelChanged():
return levelChanged(_that);case DeskMuteChanged():
return muteChanged(_that);case DeskAppsWatched():
return appsWatched(_that);case DeskStreamCommanded():
return streamCommanded(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeskStarted value)?  started,TResult? Function( DeskControlPressed value)?  controlPressed,TResult? Function( DeskLevelChanged value)?  levelChanged,TResult? Function( DeskMuteChanged value)?  muteChanged,TResult? Function( DeskAppsWatched value)?  appsWatched,TResult? Function( DeskStreamCommanded value)?  streamCommanded,}){
final _that = this;
switch (_that) {
case DeskStarted() when started != null:
return started(_that);case DeskControlPressed() when controlPressed != null:
return controlPressed(_that);case DeskLevelChanged() when levelChanged != null:
return levelChanged(_that);case DeskMuteChanged() when muteChanged != null:
return muteChanged(_that);case DeskAppsWatched() when appsWatched != null:
return appsWatched(_that);case DeskStreamCommanded() when streamCommanded != null:
return streamCommanded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( MusicCommand command)?  controlPressed,TResult Function( int channel,  int level)?  levelChanged,TResult Function( int channel,  bool muted)?  muteChanged,TResult Function( bool watching)?  appsWatched,TResult Function( StreamCommand command)?  streamCommanded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeskStarted() when started != null:
return started();case DeskControlPressed() when controlPressed != null:
return controlPressed(_that.command);case DeskLevelChanged() when levelChanged != null:
return levelChanged(_that.channel,_that.level);case DeskMuteChanged() when muteChanged != null:
return muteChanged(_that.channel,_that.muted);case DeskAppsWatched() when appsWatched != null:
return appsWatched(_that.watching);case DeskStreamCommanded() when streamCommanded != null:
return streamCommanded(_that.command);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( MusicCommand command)  controlPressed,required TResult Function( int channel,  int level)  levelChanged,required TResult Function( int channel,  bool muted)  muteChanged,required TResult Function( bool watching)  appsWatched,required TResult Function( StreamCommand command)  streamCommanded,}) {final _that = this;
switch (_that) {
case DeskStarted():
return started();case DeskControlPressed():
return controlPressed(_that.command);case DeskLevelChanged():
return levelChanged(_that.channel,_that.level);case DeskMuteChanged():
return muteChanged(_that.channel,_that.muted);case DeskAppsWatched():
return appsWatched(_that.watching);case DeskStreamCommanded():
return streamCommanded(_that.command);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( MusicCommand command)?  controlPressed,TResult? Function( int channel,  int level)?  levelChanged,TResult? Function( int channel,  bool muted)?  muteChanged,TResult? Function( bool watching)?  appsWatched,TResult? Function( StreamCommand command)?  streamCommanded,}) {final _that = this;
switch (_that) {
case DeskStarted() when started != null:
return started();case DeskControlPressed() when controlPressed != null:
return controlPressed(_that.command);case DeskLevelChanged() when levelChanged != null:
return levelChanged(_that.channel,_that.level);case DeskMuteChanged() when muteChanged != null:
return muteChanged(_that.channel,_that.muted);case DeskAppsWatched() when appsWatched != null:
return appsWatched(_that.watching);case DeskStreamCommanded() when streamCommanded != null:
return streamCommanded(_that.command);case _:
  return null;

}
}

}

/// @nodoc


class DeskStarted implements DeskEvent {
  const DeskStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskEvent.started()';
}


}




/// @nodoc


class DeskControlPressed implements DeskEvent {
  const DeskControlPressed({required this.command});
  

 final  MusicCommand command;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskControlPressedCopyWith<DeskControlPressed> get copyWith => _$DeskControlPressedCopyWithImpl<DeskControlPressed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskControlPressed&&(identical(other.command, command) || other.command == command));
}


@override
int get hashCode => Object.hash(runtimeType,command);

@override
String toString() {
  return 'DeskEvent.controlPressed(command: $command)';
}


}

/// @nodoc
abstract mixin class $DeskControlPressedCopyWith<$Res> implements $DeskEventCopyWith<$Res> {
  factory $DeskControlPressedCopyWith(DeskControlPressed value, $Res Function(DeskControlPressed) _then) = _$DeskControlPressedCopyWithImpl;
@useResult
$Res call({
 MusicCommand command
});




}
/// @nodoc
class _$DeskControlPressedCopyWithImpl<$Res>
    implements $DeskControlPressedCopyWith<$Res> {
  _$DeskControlPressedCopyWithImpl(this._self, this._then);

  final DeskControlPressed _self;
  final $Res Function(DeskControlPressed) _then;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? command = null,}) {
  return _then(DeskControlPressed(
command: null == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as MusicCommand,
  ));
}


}

/// @nodoc


class DeskLevelChanged implements DeskEvent {
  const DeskLevelChanged({required this.channel, required this.level});
  

 final  int channel;
 final  int level;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskLevelChangedCopyWith<DeskLevelChanged> get copyWith => _$DeskLevelChangedCopyWithImpl<DeskLevelChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskLevelChanged&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode => Object.hash(runtimeType,channel,level);

@override
String toString() {
  return 'DeskEvent.levelChanged(channel: $channel, level: $level)';
}


}

/// @nodoc
abstract mixin class $DeskLevelChangedCopyWith<$Res> implements $DeskEventCopyWith<$Res> {
  factory $DeskLevelChangedCopyWith(DeskLevelChanged value, $Res Function(DeskLevelChanged) _then) = _$DeskLevelChangedCopyWithImpl;
@useResult
$Res call({
 int channel, int level
});




}
/// @nodoc
class _$DeskLevelChangedCopyWithImpl<$Res>
    implements $DeskLevelChangedCopyWith<$Res> {
  _$DeskLevelChangedCopyWithImpl(this._self, this._then);

  final DeskLevelChanged _self;
  final $Res Function(DeskLevelChanged) _then;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? level = null,}) {
  return _then(DeskLevelChanged(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as int,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class DeskMuteChanged implements DeskEvent {
  const DeskMuteChanged({required this.channel, required this.muted});
  

 final  int channel;
 final  bool muted;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskMuteChangedCopyWith<DeskMuteChanged> get copyWith => _$DeskMuteChangedCopyWithImpl<DeskMuteChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskMuteChanged&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.muted, muted) || other.muted == muted));
}


@override
int get hashCode => Object.hash(runtimeType,channel,muted);

@override
String toString() {
  return 'DeskEvent.muteChanged(channel: $channel, muted: $muted)';
}


}

/// @nodoc
abstract mixin class $DeskMuteChangedCopyWith<$Res> implements $DeskEventCopyWith<$Res> {
  factory $DeskMuteChangedCopyWith(DeskMuteChanged value, $Res Function(DeskMuteChanged) _then) = _$DeskMuteChangedCopyWithImpl;
@useResult
$Res call({
 int channel, bool muted
});




}
/// @nodoc
class _$DeskMuteChangedCopyWithImpl<$Res>
    implements $DeskMuteChangedCopyWith<$Res> {
  _$DeskMuteChangedCopyWithImpl(this._self, this._then);

  final DeskMuteChanged _self;
  final $Res Function(DeskMuteChanged) _then;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? channel = null,Object? muted = null,}) {
  return _then(DeskMuteChanged(
channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class DeskAppsWatched implements DeskEvent {
  const DeskAppsWatched({required this.watching});
  

 final  bool watching;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskAppsWatchedCopyWith<DeskAppsWatched> get copyWith => _$DeskAppsWatchedCopyWithImpl<DeskAppsWatched>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskAppsWatched&&(identical(other.watching, watching) || other.watching == watching));
}


@override
int get hashCode => Object.hash(runtimeType,watching);

@override
String toString() {
  return 'DeskEvent.appsWatched(watching: $watching)';
}


}

/// @nodoc
abstract mixin class $DeskAppsWatchedCopyWith<$Res> implements $DeskEventCopyWith<$Res> {
  factory $DeskAppsWatchedCopyWith(DeskAppsWatched value, $Res Function(DeskAppsWatched) _then) = _$DeskAppsWatchedCopyWithImpl;
@useResult
$Res call({
 bool watching
});




}
/// @nodoc
class _$DeskAppsWatchedCopyWithImpl<$Res>
    implements $DeskAppsWatchedCopyWith<$Res> {
  _$DeskAppsWatchedCopyWithImpl(this._self, this._then);

  final DeskAppsWatched _self;
  final $Res Function(DeskAppsWatched) _then;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? watching = null,}) {
  return _then(DeskAppsWatched(
watching: null == watching ? _self.watching : watching // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class DeskStreamCommanded implements DeskEvent {
  const DeskStreamCommanded({required this.command});
  

 final  StreamCommand command;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskStreamCommandedCopyWith<DeskStreamCommanded> get copyWith => _$DeskStreamCommandedCopyWithImpl<DeskStreamCommanded>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskStreamCommanded&&(identical(other.command, command) || other.command == command));
}


@override
int get hashCode => Object.hash(runtimeType,command);

@override
String toString() {
  return 'DeskEvent.streamCommanded(command: $command)';
}


}

/// @nodoc
abstract mixin class $DeskStreamCommandedCopyWith<$Res> implements $DeskEventCopyWith<$Res> {
  factory $DeskStreamCommandedCopyWith(DeskStreamCommanded value, $Res Function(DeskStreamCommanded) _then) = _$DeskStreamCommandedCopyWithImpl;
@useResult
$Res call({
 StreamCommand command
});


$StreamCommandCopyWith<$Res> get command;

}
/// @nodoc
class _$DeskStreamCommandedCopyWithImpl<$Res>
    implements $DeskStreamCommandedCopyWith<$Res> {
  _$DeskStreamCommandedCopyWithImpl(this._self, this._then);

  final DeskStreamCommanded _self;
  final $Res Function(DeskStreamCommanded) _then;

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? command = null,}) {
  return _then(DeskStreamCommanded(
command: null == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as StreamCommand,
  ));
}

/// Create a copy of DeskEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamCommandCopyWith<$Res> get command {
  
  return $StreamCommandCopyWith<$Res>(_self.command, (value) {
    return _then(_self.copyWith(command: value));
  });
}
}

/// @nodoc
mixin _$DeskState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskState()';
}


}

/// @nodoc
class $DeskStateCopyWith<$Res>  {
$DeskStateCopyWith(DeskState _, $Res Function(DeskState) __);
}


/// Adds pattern-matching-related methods to [DeskState].
extension DeskStatePatterns on DeskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeskInitial value)?  initial,TResult Function( DeskLoading value)?  loading,TResult Function( DeskSuccess value)?  success,TResult Function( DeskError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeskInitial() when initial != null:
return initial(_that);case DeskLoading() when loading != null:
return loading(_that);case DeskSuccess() when success != null:
return success(_that);case DeskError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeskInitial value)  initial,required TResult Function( DeskLoading value)  loading,required TResult Function( DeskSuccess value)  success,required TResult Function( DeskError value)  error,}){
final _that = this;
switch (_that) {
case DeskInitial():
return initial(_that);case DeskLoading():
return loading(_that);case DeskSuccess():
return success(_that);case DeskError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeskInitial value)?  initial,TResult? Function( DeskLoading value)?  loading,TResult? Function( DeskSuccess value)?  success,TResult? Function( DeskError value)?  error,}){
final _that = this;
switch (_that) {
case DeskInitial() when initial != null:
return initial(_that);case DeskLoading() when loading != null:
return loading(_that);case DeskSuccess() when success != null:
return success(_that);case DeskError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DeskModel desk)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeskInitial() when initial != null:
return initial();case DeskLoading() when loading != null:
return loading();case DeskSuccess() when success != null:
return success(_that.desk);case DeskError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DeskModel desk)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case DeskInitial():
return initial();case DeskLoading():
return loading();case DeskSuccess():
return success(_that.desk);case DeskError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DeskModel desk)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case DeskInitial() when initial != null:
return initial();case DeskLoading() when loading != null:
return loading();case DeskSuccess() when success != null:
return success(_that.desk);case DeskError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DeskInitial implements DeskState {
  const DeskInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskState.initial()';
}


}




/// @nodoc


class DeskLoading implements DeskState {
  const DeskLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskState.loading()';
}


}




/// @nodoc


class DeskSuccess implements DeskState {
  const DeskSuccess({required this.desk});
  

 final  DeskModel desk;

/// Create a copy of DeskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskSuccessCopyWith<DeskSuccess> get copyWith => _$DeskSuccessCopyWithImpl<DeskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskSuccess&&(identical(other.desk, desk) || other.desk == desk));
}


@override
int get hashCode => Object.hash(runtimeType,desk);

@override
String toString() {
  return 'DeskState.success(desk: $desk)';
}


}

/// @nodoc
abstract mixin class $DeskSuccessCopyWith<$Res> implements $DeskStateCopyWith<$Res> {
  factory $DeskSuccessCopyWith(DeskSuccess value, $Res Function(DeskSuccess) _then) = _$DeskSuccessCopyWithImpl;
@useResult
$Res call({
 DeskModel desk
});


$DeskModelCopyWith<$Res> get desk;

}
/// @nodoc
class _$DeskSuccessCopyWithImpl<$Res>
    implements $DeskSuccessCopyWith<$Res> {
  _$DeskSuccessCopyWithImpl(this._self, this._then);

  final DeskSuccess _self;
  final $Res Function(DeskSuccess) _then;

/// Create a copy of DeskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? desk = null,}) {
  return _then(DeskSuccess(
desk: null == desk ? _self.desk : desk // ignore: cast_nullable_to_non_nullable
as DeskModel,
  ));
}

/// Create a copy of DeskState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeskModelCopyWith<$Res> get desk {
  
  return $DeskModelCopyWith<$Res>(_self.desk, (value) {
    return _then(_self.copyWith(desk: value));
  });
}
}

/// @nodoc


class DeskError implements DeskState {
  const DeskError({required this.error});
  

 final  String error;

/// Create a copy of DeskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskErrorCopyWith<DeskError> get copyWith => _$DeskErrorCopyWithImpl<DeskError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DeskState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $DeskErrorCopyWith<$Res> implements $DeskStateCopyWith<$Res> {
  factory $DeskErrorCopyWith(DeskError value, $Res Function(DeskError) _then) = _$DeskErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$DeskErrorCopyWithImpl<$Res>
    implements $DeskErrorCopyWith<$Res> {
  _$DeskErrorCopyWithImpl(this._self, this._then);

  final DeskError _self;
  final $Res Function(DeskError) _then;

/// Create a copy of DeskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DeskError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
