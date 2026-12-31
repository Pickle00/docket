// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DisplaySettingsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplaySettingsEvent()';
}


}

/// @nodoc
class $DisplaySettingsEventCopyWith<$Res>  {
$DisplaySettingsEventCopyWith(DisplaySettingsEvent _, $Res Function(DisplaySettingsEvent) __);
}


/// Adds pattern-matching-related methods to [DisplaySettingsEvent].
extension DisplaySettingsEventPatterns on DisplaySettingsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisplaySettingsStarted value)?  started,TResult Function( DisplaySettingsChanged value)?  changed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisplaySettingsStarted() when started != null:
return started(_that);case DisplaySettingsChanged() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisplaySettingsStarted value)  started,required TResult Function( DisplaySettingsChanged value)  changed,}){
final _that = this;
switch (_that) {
case DisplaySettingsStarted():
return started(_that);case DisplaySettingsChanged():
return changed(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisplaySettingsStarted value)?  started,TResult? Function( DisplaySettingsChanged value)?  changed,}){
final _that = this;
switch (_that) {
case DisplaySettingsStarted() when started != null:
return started(_that);case DisplaySettingsChanged() when changed != null:
return changed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DisplaySettingsModel settings)?  changed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisplaySettingsStarted() when started != null:
return started();case DisplaySettingsChanged() when changed != null:
return changed(_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DisplaySettingsModel settings)  changed,}) {final _that = this;
switch (_that) {
case DisplaySettingsStarted():
return started();case DisplaySettingsChanged():
return changed(_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DisplaySettingsModel settings)?  changed,}) {final _that = this;
switch (_that) {
case DisplaySettingsStarted() when started != null:
return started();case DisplaySettingsChanged() when changed != null:
return changed(_that.settings);case _:
  return null;

}
}

}

/// @nodoc


class DisplaySettingsStarted implements DisplaySettingsEvent {
  const DisplaySettingsStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplaySettingsEvent.started()';
}


}




/// @nodoc


class DisplaySettingsChanged implements DisplaySettingsEvent {
  const DisplaySettingsChanged({required this.settings});
  

 final  DisplaySettingsModel settings;

/// Create a copy of DisplaySettingsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsChangedCopyWith<DisplaySettingsChanged> get copyWith => _$DisplaySettingsChangedCopyWithImpl<DisplaySettingsChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsChanged&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'DisplaySettingsEvent.changed(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsChangedCopyWith<$Res> implements $DisplaySettingsEventCopyWith<$Res> {
  factory $DisplaySettingsChangedCopyWith(DisplaySettingsChanged value, $Res Function(DisplaySettingsChanged) _then) = _$DisplaySettingsChangedCopyWithImpl;
@useResult
$Res call({
 DisplaySettingsModel settings
});


$DisplaySettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$DisplaySettingsChangedCopyWithImpl<$Res>
    implements $DisplaySettingsChangedCopyWith<$Res> {
  _$DisplaySettingsChangedCopyWithImpl(this._self, this._then);

  final DisplaySettingsChanged _self;
  final $Res Function(DisplaySettingsChanged) _then;

/// Create a copy of DisplaySettingsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(DisplaySettingsChanged(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as DisplaySettingsModel,
  ));
}

/// Create a copy of DisplaySettingsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplaySettingsModelCopyWith<$Res> get settings {
  
  return $DisplaySettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc
mixin _$DisplaySettingsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplaySettingsState()';
}


}

/// @nodoc
class $DisplaySettingsStateCopyWith<$Res>  {
$DisplaySettingsStateCopyWith(DisplaySettingsState _, $Res Function(DisplaySettingsState) __);
}


/// Adds pattern-matching-related methods to [DisplaySettingsState].
extension DisplaySettingsStatePatterns on DisplaySettingsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DisplaySettingsInitial value)?  initial,TResult Function( DisplaySettingsLoading value)?  loading,TResult Function( DisplaySettingsSuccess value)?  success,TResult Function( DisplaySettingsError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DisplaySettingsInitial() when initial != null:
return initial(_that);case DisplaySettingsLoading() when loading != null:
return loading(_that);case DisplaySettingsSuccess() when success != null:
return success(_that);case DisplaySettingsError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DisplaySettingsInitial value)  initial,required TResult Function( DisplaySettingsLoading value)  loading,required TResult Function( DisplaySettingsSuccess value)  success,required TResult Function( DisplaySettingsError value)  error,}){
final _that = this;
switch (_that) {
case DisplaySettingsInitial():
return initial(_that);case DisplaySettingsLoading():
return loading(_that);case DisplaySettingsSuccess():
return success(_that);case DisplaySettingsError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DisplaySettingsInitial value)?  initial,TResult? Function( DisplaySettingsLoading value)?  loading,TResult? Function( DisplaySettingsSuccess value)?  success,TResult? Function( DisplaySettingsError value)?  error,}){
final _that = this;
switch (_that) {
case DisplaySettingsInitial() when initial != null:
return initial(_that);case DisplaySettingsLoading() when loading != null:
return loading(_that);case DisplaySettingsSuccess() when success != null:
return success(_that);case DisplaySettingsError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DisplaySettingsModel settings)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DisplaySettingsInitial() when initial != null:
return initial();case DisplaySettingsLoading() when loading != null:
return loading();case DisplaySettingsSuccess() when success != null:
return success(_that.settings);case DisplaySettingsError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DisplaySettingsModel settings)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case DisplaySettingsInitial():
return initial();case DisplaySettingsLoading():
return loading();case DisplaySettingsSuccess():
return success(_that.settings);case DisplaySettingsError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DisplaySettingsModel settings)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case DisplaySettingsInitial() when initial != null:
return initial();case DisplaySettingsLoading() when loading != null:
return loading();case DisplaySettingsSuccess() when success != null:
return success(_that.settings);case DisplaySettingsError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DisplaySettingsInitial implements DisplaySettingsState {
  const DisplaySettingsInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplaySettingsState.initial()';
}


}




/// @nodoc


class DisplaySettingsLoading implements DisplaySettingsState {
  const DisplaySettingsLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DisplaySettingsState.loading()';
}


}




/// @nodoc


class DisplaySettingsSuccess implements DisplaySettingsState {
  const DisplaySettingsSuccess({required this.settings});
  

 final  DisplaySettingsModel settings;

/// Create a copy of DisplaySettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsSuccessCopyWith<DisplaySettingsSuccess> get copyWith => _$DisplaySettingsSuccessCopyWithImpl<DisplaySettingsSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsSuccess&&(identical(other.settings, settings) || other.settings == settings));
}


@override
int get hashCode => Object.hash(runtimeType,settings);

@override
String toString() {
  return 'DisplaySettingsState.success(settings: $settings)';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsSuccessCopyWith<$Res> implements $DisplaySettingsStateCopyWith<$Res> {
  factory $DisplaySettingsSuccessCopyWith(DisplaySettingsSuccess value, $Res Function(DisplaySettingsSuccess) _then) = _$DisplaySettingsSuccessCopyWithImpl;
@useResult
$Res call({
 DisplaySettingsModel settings
});


$DisplaySettingsModelCopyWith<$Res> get settings;

}
/// @nodoc
class _$DisplaySettingsSuccessCopyWithImpl<$Res>
    implements $DisplaySettingsSuccessCopyWith<$Res> {
  _$DisplaySettingsSuccessCopyWithImpl(this._self, this._then);

  final DisplaySettingsSuccess _self;
  final $Res Function(DisplaySettingsSuccess) _then;

/// Create a copy of DisplaySettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? settings = null,}) {
  return _then(DisplaySettingsSuccess(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as DisplaySettingsModel,
  ));
}

/// Create a copy of DisplaySettingsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplaySettingsModelCopyWith<$Res> get settings {
  
  return $DisplaySettingsModelCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

/// @nodoc


class DisplaySettingsError implements DisplaySettingsState {
  const DisplaySettingsError({required this.error});
  

 final  String error;

/// Create a copy of DisplaySettingsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsErrorCopyWith<DisplaySettingsError> get copyWith => _$DisplaySettingsErrorCopyWithImpl<DisplaySettingsError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettingsError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DisplaySettingsState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsErrorCopyWith<$Res> implements $DisplaySettingsStateCopyWith<$Res> {
  factory $DisplaySettingsErrorCopyWith(DisplaySettingsError value, $Res Function(DisplaySettingsError) _then) = _$DisplaySettingsErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$DisplaySettingsErrorCopyWithImpl<$Res>
    implements $DisplaySettingsErrorCopyWith<$Res> {
  _$DisplaySettingsErrorCopyWithImpl(this._self, this._then);

  final DisplaySettingsError _self;
  final $Res Function(DisplaySettingsError) _then;

/// Create a copy of DisplaySettingsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DisplaySettingsError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
