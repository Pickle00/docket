// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'music_settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MusicSettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MusicSettingsEvent()';
}


}

/// @nodoc
class $MusicSettingsEventCopyWith<$Res>  {
$MusicSettingsEventCopyWith(MusicSettingsEvent _, $Res Function(MusicSettingsEvent) __);
}


/// Adds pattern-matching-related methods to [MusicSettingsEvent].
extension MusicSettingsEventPatterns on MusicSettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MusicSettingsStarted value)?  started,TResult Function( SpotifyToggled value)?  spotifyToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MusicSettingsStarted() when started != null:
return started(_that);case SpotifyToggled() when spotifyToggled != null:
return spotifyToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MusicSettingsStarted value)  started,required TResult Function( SpotifyToggled value)  spotifyToggled,}){
final _that = this;
switch (_that) {
case MusicSettingsStarted():
return started(_that);case SpotifyToggled():
return spotifyToggled(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MusicSettingsStarted value)?  started,TResult? Function( SpotifyToggled value)?  spotifyToggled,}){
final _that = this;
switch (_that) {
case MusicSettingsStarted() when started != null:
return started(_that);case SpotifyToggled() when spotifyToggled != null:
return spotifyToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( bool enabled)?  spotifyToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MusicSettingsStarted() when started != null:
return started();case SpotifyToggled() when spotifyToggled != null:
return spotifyToggled(_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( bool enabled)  spotifyToggled,}) {final _that = this;
switch (_that) {
case MusicSettingsStarted():
return started();case SpotifyToggled():
return spotifyToggled(_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( bool enabled)?  spotifyToggled,}) {final _that = this;
switch (_that) {
case MusicSettingsStarted() when started != null:
return started();case SpotifyToggled() when spotifyToggled != null:
return spotifyToggled(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc


class MusicSettingsStarted implements MusicSettingsEvent {
  const MusicSettingsStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MusicSettingsEvent.started()';
}


}




/// @nodoc


class SpotifyToggled implements MusicSettingsEvent {
  const SpotifyToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of MusicSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpotifyToggledCopyWith<SpotifyToggled> get copyWith => _$SpotifyToggledCopyWithImpl<SpotifyToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpotifyToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'MusicSettingsEvent.spotifyToggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $SpotifyToggledCopyWith<$Res> implements $MusicSettingsEventCopyWith<$Res> {
  factory $SpotifyToggledCopyWith(SpotifyToggled value, $Res Function(SpotifyToggled) _then) = _$SpotifyToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$SpotifyToggledCopyWithImpl<$Res>
    implements $SpotifyToggledCopyWith<$Res> {
  _$SpotifyToggledCopyWithImpl(this._self, this._then);

  final SpotifyToggled _self;
  final $Res Function(SpotifyToggled) _then;

/// Create a copy of MusicSettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(SpotifyToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MusicSettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MusicSettingsState()';
}


}

/// @nodoc
class $MusicSettingsStateCopyWith<$Res>  {
$MusicSettingsStateCopyWith(MusicSettingsState _, $Res Function(MusicSettingsState) __);
}


/// Adds pattern-matching-related methods to [MusicSettingsState].
extension MusicSettingsStatePatterns on MusicSettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MusicSettingsInitial value)?  initial,TResult Function( MusicSettingsLoading value)?  loading,TResult Function( MusicSettingsSuccess value)?  success,TResult Function( MusicSettingsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MusicSettingsInitial() when initial != null:
return initial(_that);case MusicSettingsLoading() when loading != null:
return loading(_that);case MusicSettingsSuccess() when success != null:
return success(_that);case MusicSettingsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MusicSettingsInitial value)  initial,required TResult Function( MusicSettingsLoading value)  loading,required TResult Function( MusicSettingsSuccess value)  success,required TResult Function( MusicSettingsError value)  error,}){
final _that = this;
switch (_that) {
case MusicSettingsInitial():
return initial(_that);case MusicSettingsLoading():
return loading(_that);case MusicSettingsSuccess():
return success(_that);case MusicSettingsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MusicSettingsInitial value)?  initial,TResult? Function( MusicSettingsLoading value)?  loading,TResult? Function( MusicSettingsSuccess value)?  success,TResult? Function( MusicSettingsError value)?  error,}){
final _that = this;
switch (_that) {
case MusicSettingsInitial() when initial != null:
return initial(_that);case MusicSettingsLoading() when loading != null:
return loading(_that);case MusicSettingsSuccess() when success != null:
return success(_that);case MusicSettingsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( MusicSettingsModel settings,  bool youtubeLinked)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MusicSettingsInitial() when initial != null:
return initial();case MusicSettingsLoading() when loading != null:
return loading();case MusicSettingsSuccess() when success != null:
return success(_that.settings,_that.youtubeLinked);case MusicSettingsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( MusicSettingsModel settings,  bool youtubeLinked)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case MusicSettingsInitial():
return initial();case MusicSettingsLoading():
return loading();case MusicSettingsSuccess():
return success(_that.settings,_that.youtubeLinked);case MusicSettingsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( MusicSettingsModel settings,  bool youtubeLinked)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case MusicSettingsInitial() when initial != null:
return initial();case MusicSettingsLoading() when loading != null:
return loading();case MusicSettingsSuccess() when success != null:
return success(_that.settings,_that.youtubeLinked);case MusicSettingsError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class MusicSettingsInitial implements MusicSettingsState {
  const MusicSettingsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MusicSettingsState.initial()';
}


}




/// @nodoc


class MusicSettingsLoading implements MusicSettingsState {
  const MusicSettingsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'MusicSettingsState.loading()';
}


}




/// @nodoc


class MusicSettingsSuccess implements MusicSettingsState {
  const MusicSettingsSuccess({required this.settings, this.youtubeLinked = false});
  

 final  MusicSettingsModel settings;
/// Whether the browser extension is connected now.
@JsonKey() final  bool youtubeLinked;

/// Create a copy of MusicSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MusicSettingsSuccessCopyWith<MusicSettingsSuccess> get copyWith => _$MusicSettingsSuccessCopyWithImpl<MusicSettingsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsSuccess&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.youtubeLinked, youtubeLinked) || other.youtubeLinked == youtubeLinked));
}


@override
int get hashCode => Object.hash(runtimeType,settings,youtubeLinked);

@override
String toString() {
  return 'MusicSettingsState.success(settings: $settings, youtubeLinked: $youtubeLinked)';
}


}

/// @nodoc
abstract mixin class $MusicSettingsSuccessCopyWith<$Res> implements $MusicSettingsStateCopyWith<$Res> {
  factory $MusicSettingsSuccessCopyWith(MusicSettingsSuccess value, $Res Function(MusicSettingsSuccess) _then) = _$MusicSettingsSuccessCopyWithImpl;
@useResult
$Res call({
 MusicSettingsModel settings, bool youtubeLinked
});


$MusicSettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$MusicSettingsSuccessCopyWithImpl<$Res>
    implements $MusicSettingsSuccessCopyWith<$Res> {
  _$MusicSettingsSuccessCopyWithImpl(this._self, this._then);

  final MusicSettingsSuccess _self;
  final $Res Function(MusicSettingsSuccess) _then;

/// Create a copy of MusicSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? youtubeLinked = null,}) {
  return _then(MusicSettingsSuccess(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as MusicSettingsModel,youtubeLinked: null == youtubeLinked ? _self.youtubeLinked : youtubeLinked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MusicSettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MusicSettingsModelCopyWith<$Res> get settings {
  
  return $MusicSettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class MusicSettingsError implements MusicSettingsState {
  const MusicSettingsError({required this.error});
  

 final  String error;

/// Create a copy of MusicSettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MusicSettingsErrorCopyWith<MusicSettingsError> get copyWith => _$MusicSettingsErrorCopyWithImpl<MusicSettingsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicSettingsError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'MusicSettingsState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $MusicSettingsErrorCopyWith<$Res> implements $MusicSettingsStateCopyWith<$Res> {
  factory $MusicSettingsErrorCopyWith(MusicSettingsError value, $Res Function(MusicSettingsError) _then) = _$MusicSettingsErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$MusicSettingsErrorCopyWithImpl<$Res>
    implements $MusicSettingsErrorCopyWith<$Res> {
  _$MusicSettingsErrorCopyWithImpl(this._self, this._then);

  final MusicSettingsError _self;
  final $Res Function(MusicSettingsError) _then;

/// Create a copy of MusicSettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(MusicSettingsError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
