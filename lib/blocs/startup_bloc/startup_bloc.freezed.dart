// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'startup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StartupEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StartupEvent()';
}


}

/// @nodoc
class $StartupEventCopyWith<$Res>  {
$StartupEventCopyWith(StartupEvent _, $Res Function(StartupEvent) __);
}


/// Adds pattern-matching-related methods to [StartupEvent].
extension StartupEventPatterns on StartupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartupStarted value)?  started,TResult Function( StartupToggled value)?  toggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartupStarted() when started != null:
return started(_that);case StartupToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartupStarted value)  started,required TResult Function( StartupToggled value)  toggled,}){
final _that = this;
switch (_that) {
case StartupStarted():
return started(_that);case StartupToggled():
return toggled(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartupStarted value)?  started,TResult? Function( StartupToggled value)?  toggled,}){
final _that = this;
switch (_that) {
case StartupStarted() when started != null:
return started(_that);case StartupToggled() when toggled != null:
return toggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( bool enabled)?  toggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartupStarted() when started != null:
return started();case StartupToggled() when toggled != null:
return toggled(_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( bool enabled)  toggled,}) {final _that = this;
switch (_that) {
case StartupStarted():
return started();case StartupToggled():
return toggled(_that.enabled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( bool enabled)?  toggled,}) {final _that = this;
switch (_that) {
case StartupStarted() when started != null:
return started();case StartupToggled() when toggled != null:
return toggled(_that.enabled);case _:
  return null;

}
}

}

/// @nodoc


class StartupStarted implements StartupEvent {
  const StartupStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StartupEvent.started()';
}


}




/// @nodoc


class StartupToggled implements StartupEvent {
  const StartupToggled({required this.enabled});
  

 final  bool enabled;

/// Create a copy of StartupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartupToggledCopyWith<StartupToggled> get copyWith => _$StartupToggledCopyWithImpl<StartupToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupToggled&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'StartupEvent.toggled(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $StartupToggledCopyWith<$Res> implements $StartupEventCopyWith<$Res> {
  factory $StartupToggledCopyWith(StartupToggled value, $Res Function(StartupToggled) _then) = _$StartupToggledCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$StartupToggledCopyWithImpl<$Res>
    implements $StartupToggledCopyWith<$Res> {
  _$StartupToggledCopyWithImpl(this._self, this._then);

  final StartupToggled _self;
  final $Res Function(StartupToggled) _then;

/// Create a copy of StartupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(StartupToggled(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$StartupState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StartupState()';
}


}

/// @nodoc
class $StartupStateCopyWith<$Res>  {
$StartupStateCopyWith(StartupState _, $Res Function(StartupState) __);
}


/// Adds pattern-matching-related methods to [StartupState].
extension StartupStatePatterns on StartupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StartupInitial value)?  initial,TResult Function( StartupLoading value)?  loading,TResult Function( StartupSuccess value)?  success,TResult Function( StartupError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StartupInitial() when initial != null:
return initial(_that);case StartupLoading() when loading != null:
return loading(_that);case StartupSuccess() when success != null:
return success(_that);case StartupError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StartupInitial value)  initial,required TResult Function( StartupLoading value)  loading,required TResult Function( StartupSuccess value)  success,required TResult Function( StartupError value)  error,}){
final _that = this;
switch (_that) {
case StartupInitial():
return initial(_that);case StartupLoading():
return loading(_that);case StartupSuccess():
return success(_that);case StartupError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StartupInitial value)?  initial,TResult? Function( StartupLoading value)?  loading,TResult? Function( StartupSuccess value)?  success,TResult? Function( StartupError value)?  error,}){
final _that = this;
switch (_that) {
case StartupInitial() when initial != null:
return initial(_that);case StartupLoading() when loading != null:
return loading(_that);case StartupSuccess() when success != null:
return success(_that);case StartupError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( bool enabled)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StartupInitial() when initial != null:
return initial();case StartupLoading() when loading != null:
return loading();case StartupSuccess() when success != null:
return success(_that.enabled);case StartupError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( bool enabled)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case StartupInitial():
return initial();case StartupLoading():
return loading();case StartupSuccess():
return success(_that.enabled);case StartupError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( bool enabled)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case StartupInitial() when initial != null:
return initial();case StartupLoading() when loading != null:
return loading();case StartupSuccess() when success != null:
return success(_that.enabled);case StartupError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class StartupInitial implements StartupState {
  const StartupInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StartupState.initial()';
}


}




/// @nodoc


class StartupLoading implements StartupState {
  const StartupLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'StartupState.loading()';
}


}




/// @nodoc


class StartupSuccess implements StartupState {
  const StartupSuccess({required this.enabled});
  

 final  bool enabled;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartupSuccessCopyWith<StartupSuccess> get copyWith => _$StartupSuccessCopyWithImpl<StartupSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupSuccess&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode => Object.hash(runtimeType,enabled);

@override
String toString() {
  return 'StartupState.success(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $StartupSuccessCopyWith<$Res> implements $StartupStateCopyWith<$Res> {
  factory $StartupSuccessCopyWith(StartupSuccess value, $Res Function(StartupSuccess) _then) = _$StartupSuccessCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$StartupSuccessCopyWithImpl<$Res>
    implements $StartupSuccessCopyWith<$Res> {
  _$StartupSuccessCopyWithImpl(this._self, this._then);

  final StartupSuccess _self;
  final $Res Function(StartupSuccess) _then;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(StartupSuccess(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class StartupError implements StartupState {
  const StartupError({required this.error});
  

 final  String error;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartupErrorCopyWith<StartupError> get copyWith => _$StartupErrorCopyWithImpl<StartupError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartupError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'StartupState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $StartupErrorCopyWith<$Res> implements $StartupStateCopyWith<$Res> {
  factory $StartupErrorCopyWith(StartupError value, $Res Function(StartupError) _then) = _$StartupErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$StartupErrorCopyWithImpl<$Res>
    implements $StartupErrorCopyWith<$Res> {
  _$StartupErrorCopyWithImpl(this._self, this._then);

  final StartupError _self;
  final $Res Function(StartupError) _then;

/// Create a copy of StartupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(StartupError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
