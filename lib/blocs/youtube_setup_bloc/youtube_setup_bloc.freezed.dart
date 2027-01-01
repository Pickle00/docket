// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'youtube_setup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$YoutubeSetupEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupEvent()';
}


}

/// @nodoc
class $YoutubeSetupEventCopyWith<$Res>  {
$YoutubeSetupEventCopyWith(YoutubeSetupEvent _, $Res Function(YoutubeSetupEvent) __);
}


/// Adds pattern-matching-related methods to [YoutubeSetupEvent].
extension YoutubeSetupEventPatterns on YoutubeSetupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( YoutubeSetupStarted value)?  started,TResult Function( YoutubeKeyCopied value)?  keyCopied,TResult Function( YoutubeFolderOpened value)?  folderOpened,TResult Function( YoutubeDisconnected value)?  disconnected,required TResult orElse(),}){
final _that = this;
switch (_that) {
case YoutubeSetupStarted() when started != null:
return started(_that);case YoutubeKeyCopied() when keyCopied != null:
return keyCopied(_that);case YoutubeFolderOpened() when folderOpened != null:
return folderOpened(_that);case YoutubeDisconnected() when disconnected != null:
return disconnected(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( YoutubeSetupStarted value)  started,required TResult Function( YoutubeKeyCopied value)  keyCopied,required TResult Function( YoutubeFolderOpened value)  folderOpened,required TResult Function( YoutubeDisconnected value)  disconnected,}){
final _that = this;
switch (_that) {
case YoutubeSetupStarted():
return started(_that);case YoutubeKeyCopied():
return keyCopied(_that);case YoutubeFolderOpened():
return folderOpened(_that);case YoutubeDisconnected():
return disconnected(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( YoutubeSetupStarted value)?  started,TResult? Function( YoutubeKeyCopied value)?  keyCopied,TResult? Function( YoutubeFolderOpened value)?  folderOpened,TResult? Function( YoutubeDisconnected value)?  disconnected,}){
final _that = this;
switch (_that) {
case YoutubeSetupStarted() when started != null:
return started(_that);case YoutubeKeyCopied() when keyCopied != null:
return keyCopied(_that);case YoutubeFolderOpened() when folderOpened != null:
return folderOpened(_that);case YoutubeDisconnected() when disconnected != null:
return disconnected(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  keyCopied,TResult Function()?  folderOpened,TResult Function()?  disconnected,required TResult orElse(),}) {final _that = this;
switch (_that) {
case YoutubeSetupStarted() when started != null:
return started();case YoutubeKeyCopied() when keyCopied != null:
return keyCopied();case YoutubeFolderOpened() when folderOpened != null:
return folderOpened();case YoutubeDisconnected() when disconnected != null:
return disconnected();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  keyCopied,required TResult Function()  folderOpened,required TResult Function()  disconnected,}) {final _that = this;
switch (_that) {
case YoutubeSetupStarted():
return started();case YoutubeKeyCopied():
return keyCopied();case YoutubeFolderOpened():
return folderOpened();case YoutubeDisconnected():
return disconnected();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  keyCopied,TResult? Function()?  folderOpened,TResult? Function()?  disconnected,}) {final _that = this;
switch (_that) {
case YoutubeSetupStarted() when started != null:
return started();case YoutubeKeyCopied() when keyCopied != null:
return keyCopied();case YoutubeFolderOpened() when folderOpened != null:
return folderOpened();case YoutubeDisconnected() when disconnected != null:
return disconnected();case _:
  return null;

}
}

}

/// @nodoc


class YoutubeSetupStarted implements YoutubeSetupEvent {
  const YoutubeSetupStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupEvent.started()';
}


}




/// @nodoc


class YoutubeKeyCopied implements YoutubeSetupEvent {
  const YoutubeKeyCopied();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeKeyCopied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupEvent.keyCopied()';
}


}




/// @nodoc


class YoutubeFolderOpened implements YoutubeSetupEvent {
  const YoutubeFolderOpened();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeFolderOpened);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupEvent.folderOpened()';
}


}




/// @nodoc


class YoutubeDisconnected implements YoutubeSetupEvent {
  const YoutubeDisconnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeDisconnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupEvent.disconnected()';
}


}




/// @nodoc
mixin _$YoutubeSetupState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupState()';
}


}

/// @nodoc
class $YoutubeSetupStateCopyWith<$Res>  {
$YoutubeSetupStateCopyWith(YoutubeSetupState _, $Res Function(YoutubeSetupState) __);
}


/// Adds pattern-matching-related methods to [YoutubeSetupState].
extension YoutubeSetupStatePatterns on YoutubeSetupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( YoutubeSetupInitial value)?  initial,TResult Function( YoutubeSetupLoading value)?  loading,TResult Function( YoutubeSetupSuccess value)?  success,TResult Function( YoutubeSetupError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case YoutubeSetupInitial() when initial != null:
return initial(_that);case YoutubeSetupLoading() when loading != null:
return loading(_that);case YoutubeSetupSuccess() when success != null:
return success(_that);case YoutubeSetupError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( YoutubeSetupInitial value)  initial,required TResult Function( YoutubeSetupLoading value)  loading,required TResult Function( YoutubeSetupSuccess value)  success,required TResult Function( YoutubeSetupError value)  error,}){
final _that = this;
switch (_that) {
case YoutubeSetupInitial():
return initial(_that);case YoutubeSetupLoading():
return loading(_that);case YoutubeSetupSuccess():
return success(_that);case YoutubeSetupError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( YoutubeSetupInitial value)?  initial,TResult? Function( YoutubeSetupLoading value)?  loading,TResult? Function( YoutubeSetupSuccess value)?  success,TResult? Function( YoutubeSetupError value)?  error,}){
final _that = this;
switch (_that) {
case YoutubeSetupInitial() when initial != null:
return initial(_that);case YoutubeSetupLoading() when loading != null:
return loading(_that);case YoutubeSetupSuccess() when success != null:
return success(_that);case YoutubeSetupError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ExtensionLink link,  bool copied,  PlayerModel? player,  String? problem)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case YoutubeSetupInitial() when initial != null:
return initial();case YoutubeSetupLoading() when loading != null:
return loading();case YoutubeSetupSuccess() when success != null:
return success(_that.link,_that.copied,_that.player,_that.problem);case YoutubeSetupError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ExtensionLink link,  bool copied,  PlayerModel? player,  String? problem)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case YoutubeSetupInitial():
return initial();case YoutubeSetupLoading():
return loading();case YoutubeSetupSuccess():
return success(_that.link,_that.copied,_that.player,_that.problem);case YoutubeSetupError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ExtensionLink link,  bool copied,  PlayerModel? player,  String? problem)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case YoutubeSetupInitial() when initial != null:
return initial();case YoutubeSetupLoading() when loading != null:
return loading();case YoutubeSetupSuccess() when success != null:
return success(_that.link,_that.copied,_that.player,_that.problem);case YoutubeSetupError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class YoutubeSetupInitial implements YoutubeSetupState {
  const YoutubeSetupInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupState.initial()';
}


}




/// @nodoc


class YoutubeSetupLoading implements YoutubeSetupState {
  const YoutubeSetupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'YoutubeSetupState.loading()';
}


}




/// @nodoc


class YoutubeSetupSuccess implements YoutubeSetupState {
  const YoutubeSetupSuccess({required this.link, this.copied = false, this.player, this.problem});
  

 final  ExtensionLink link;
@JsonKey() final  bool copied;
/// What the extension says is playing.
 final  PlayerModel? player;
 final  String? problem;

/// Create a copy of YoutubeSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YoutubeSetupSuccessCopyWith<YoutubeSetupSuccess> get copyWith => _$YoutubeSetupSuccessCopyWithImpl<YoutubeSetupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupSuccess&&(identical(other.link, link) || other.link == link)&&(identical(other.copied, copied) || other.copied == copied)&&(identical(other.player, player) || other.player == player)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,link,copied,player,problem);

@override
String toString() {
  return 'YoutubeSetupState.success(link: $link, copied: $copied, player: $player, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $YoutubeSetupSuccessCopyWith<$Res> implements $YoutubeSetupStateCopyWith<$Res> {
  factory $YoutubeSetupSuccessCopyWith(YoutubeSetupSuccess value, $Res Function(YoutubeSetupSuccess) _then) = _$YoutubeSetupSuccessCopyWithImpl;
@useResult
$Res call({
 ExtensionLink link, bool copied, PlayerModel? player, String? problem
});


$PlayerModelCopyWith<$Res>? get player;

}
/// @nodoc
class _$YoutubeSetupSuccessCopyWithImpl<$Res>
    implements $YoutubeSetupSuccessCopyWith<$Res> {
  _$YoutubeSetupSuccessCopyWithImpl(this._self, this._then);

  final YoutubeSetupSuccess _self;
  final $Res Function(YoutubeSetupSuccess) _then;

/// Create a copy of YoutubeSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? link = null,Object? copied = null,Object? player = freezed,Object? problem = freezed,}) {
  return _then(YoutubeSetupSuccess(
link: null == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as ExtensionLink,copied: null == copied ? _self.copied : copied // ignore: cast_nullable_to_non_nullable
as bool,player: freezed == player ? _self.player : player // ignore: cast_nullable_to_non_nullable
as PlayerModel?,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of YoutubeSetupState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlayerModelCopyWith<$Res>? get player {
    if (_self.player == null) {
    return null;
  }

  return $PlayerModelCopyWith<$Res>(_self.player!, (value) {
    return _then(_self.copyWith(player: value));
  });
}
}

/// @nodoc


class YoutubeSetupError implements YoutubeSetupState {
  const YoutubeSetupError({required this.error});
  

 final  String error;

/// Create a copy of YoutubeSetupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$YoutubeSetupErrorCopyWith<YoutubeSetupError> get copyWith => _$YoutubeSetupErrorCopyWithImpl<YoutubeSetupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is YoutubeSetupError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'YoutubeSetupState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $YoutubeSetupErrorCopyWith<$Res> implements $YoutubeSetupStateCopyWith<$Res> {
  factory $YoutubeSetupErrorCopyWith(YoutubeSetupError value, $Res Function(YoutubeSetupError) _then) = _$YoutubeSetupErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$YoutubeSetupErrorCopyWithImpl<$Res>
    implements $YoutubeSetupErrorCopyWith<$Res> {
  _$YoutubeSetupErrorCopyWithImpl(this._self, this._then);

  final YoutubeSetupError _self;
  final $Res Function(YoutubeSetupError) _then;

/// Create a copy of YoutubeSetupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(YoutubeSetupError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
