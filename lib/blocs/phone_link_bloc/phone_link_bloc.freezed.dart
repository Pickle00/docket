// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phone_link_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhoneLinkEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkEvent()';
}


}

/// @nodoc
class $PhoneLinkEventCopyWith<$Res>  {
$PhoneLinkEventCopyWith(PhoneLinkEvent _, $Res Function(PhoneLinkEvent) __);
}


/// Adds pattern-matching-related methods to [PhoneLinkEvent].
extension PhoneLinkEventPatterns on PhoneLinkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhoneLinkStarted value)?  started,TResult Function( PhoneLinkResumed value)?  resumed,TResult Function( PhoneVisibilityChanged value)?  visibilityChanged,TResult Function( PhoneCodeConfirmed value)?  codeConfirmed,TResult Function( PhoneCodeRejected value)?  codeRejected,TResult Function( PhoneRenamed value)?  renamed,TResult Function( PhonePcForgotten value)?  pcForgotten,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhoneLinkStarted() when started != null:
return started(_that);case PhoneLinkResumed() when resumed != null:
return resumed(_that);case PhoneVisibilityChanged() when visibilityChanged != null:
return visibilityChanged(_that);case PhoneCodeConfirmed() when codeConfirmed != null:
return codeConfirmed(_that);case PhoneCodeRejected() when codeRejected != null:
return codeRejected(_that);case PhoneRenamed() when renamed != null:
return renamed(_that);case PhonePcForgotten() when pcForgotten != null:
return pcForgotten(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhoneLinkStarted value)  started,required TResult Function( PhoneLinkResumed value)  resumed,required TResult Function( PhoneVisibilityChanged value)  visibilityChanged,required TResult Function( PhoneCodeConfirmed value)  codeConfirmed,required TResult Function( PhoneCodeRejected value)  codeRejected,required TResult Function( PhoneRenamed value)  renamed,required TResult Function( PhonePcForgotten value)  pcForgotten,}){
final _that = this;
switch (_that) {
case PhoneLinkStarted():
return started(_that);case PhoneLinkResumed():
return resumed(_that);case PhoneVisibilityChanged():
return visibilityChanged(_that);case PhoneCodeConfirmed():
return codeConfirmed(_that);case PhoneCodeRejected():
return codeRejected(_that);case PhoneRenamed():
return renamed(_that);case PhonePcForgotten():
return pcForgotten(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhoneLinkStarted value)?  started,TResult? Function( PhoneLinkResumed value)?  resumed,TResult? Function( PhoneVisibilityChanged value)?  visibilityChanged,TResult? Function( PhoneCodeConfirmed value)?  codeConfirmed,TResult? Function( PhoneCodeRejected value)?  codeRejected,TResult? Function( PhoneRenamed value)?  renamed,TResult? Function( PhonePcForgotten value)?  pcForgotten,}){
final _that = this;
switch (_that) {
case PhoneLinkStarted() when started != null:
return started(_that);case PhoneLinkResumed() when resumed != null:
return resumed(_that);case PhoneVisibilityChanged() when visibilityChanged != null:
return visibilityChanged(_that);case PhoneCodeConfirmed() when codeConfirmed != null:
return codeConfirmed(_that);case PhoneCodeRejected() when codeRejected != null:
return codeRejected(_that);case PhoneRenamed() when renamed != null:
return renamed(_that);case PhonePcForgotten() when pcForgotten != null:
return pcForgotten(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  resumed,TResult Function( bool visible)?  visibilityChanged,TResult Function()?  codeConfirmed,TResult Function()?  codeRejected,TResult Function( String name)?  renamed,TResult Function( String id)?  pcForgotten,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhoneLinkStarted() when started != null:
return started();case PhoneLinkResumed() when resumed != null:
return resumed();case PhoneVisibilityChanged() when visibilityChanged != null:
return visibilityChanged(_that.visible);case PhoneCodeConfirmed() when codeConfirmed != null:
return codeConfirmed();case PhoneCodeRejected() when codeRejected != null:
return codeRejected();case PhoneRenamed() when renamed != null:
return renamed(_that.name);case PhonePcForgotten() when pcForgotten != null:
return pcForgotten(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  resumed,required TResult Function( bool visible)  visibilityChanged,required TResult Function()  codeConfirmed,required TResult Function()  codeRejected,required TResult Function( String name)  renamed,required TResult Function( String id)  pcForgotten,}) {final _that = this;
switch (_that) {
case PhoneLinkStarted():
return started();case PhoneLinkResumed():
return resumed();case PhoneVisibilityChanged():
return visibilityChanged(_that.visible);case PhoneCodeConfirmed():
return codeConfirmed();case PhoneCodeRejected():
return codeRejected();case PhoneRenamed():
return renamed(_that.name);case PhonePcForgotten():
return pcForgotten(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  resumed,TResult? Function( bool visible)?  visibilityChanged,TResult? Function()?  codeConfirmed,TResult? Function()?  codeRejected,TResult? Function( String name)?  renamed,TResult? Function( String id)?  pcForgotten,}) {final _that = this;
switch (_that) {
case PhoneLinkStarted() when started != null:
return started();case PhoneLinkResumed() when resumed != null:
return resumed();case PhoneVisibilityChanged() when visibilityChanged != null:
return visibilityChanged(_that.visible);case PhoneCodeConfirmed() when codeConfirmed != null:
return codeConfirmed();case PhoneCodeRejected() when codeRejected != null:
return codeRejected();case PhoneRenamed() when renamed != null:
return renamed(_that.name);case PhonePcForgotten() when pcForgotten != null:
return pcForgotten(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class PhoneLinkStarted implements PhoneLinkEvent {
  const PhoneLinkStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkEvent.started()';
}


}




/// @nodoc


class PhoneLinkResumed implements PhoneLinkEvent {
  const PhoneLinkResumed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkResumed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkEvent.resumed()';
}


}




/// @nodoc


class PhoneVisibilityChanged implements PhoneLinkEvent {
  const PhoneVisibilityChanged({required this.visible});
  

 final  bool visible;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneVisibilityChangedCopyWith<PhoneVisibilityChanged> get copyWith => _$PhoneVisibilityChangedCopyWithImpl<PhoneVisibilityChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneVisibilityChanged&&(identical(other.visible, visible) || other.visible == visible));
}


@override
int get hashCode => Object.hash(runtimeType,visible);

@override
String toString() {
  return 'PhoneLinkEvent.visibilityChanged(visible: $visible)';
}


}

/// @nodoc
abstract mixin class $PhoneVisibilityChangedCopyWith<$Res> implements $PhoneLinkEventCopyWith<$Res> {
  factory $PhoneVisibilityChangedCopyWith(PhoneVisibilityChanged value, $Res Function(PhoneVisibilityChanged) _then) = _$PhoneVisibilityChangedCopyWithImpl;
@useResult
$Res call({
 bool visible
});




}
/// @nodoc
class _$PhoneVisibilityChangedCopyWithImpl<$Res>
    implements $PhoneVisibilityChangedCopyWith<$Res> {
  _$PhoneVisibilityChangedCopyWithImpl(this._self, this._then);

  final PhoneVisibilityChanged _self;
  final $Res Function(PhoneVisibilityChanged) _then;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? visible = null,}) {
  return _then(PhoneVisibilityChanged(
visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PhoneCodeConfirmed implements PhoneLinkEvent {
  const PhoneCodeConfirmed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneCodeConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkEvent.codeConfirmed()';
}


}




/// @nodoc


class PhoneCodeRejected implements PhoneLinkEvent {
  const PhoneCodeRejected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneCodeRejected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkEvent.codeRejected()';
}


}




/// @nodoc


class PhoneRenamed implements PhoneLinkEvent {
  const PhoneRenamed({required this.name});
  

 final  String name;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneRenamedCopyWith<PhoneRenamed> get copyWith => _$PhoneRenamedCopyWithImpl<PhoneRenamed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneRenamed&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'PhoneLinkEvent.renamed(name: $name)';
}


}

/// @nodoc
abstract mixin class $PhoneRenamedCopyWith<$Res> implements $PhoneLinkEventCopyWith<$Res> {
  factory $PhoneRenamedCopyWith(PhoneRenamed value, $Res Function(PhoneRenamed) _then) = _$PhoneRenamedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$PhoneRenamedCopyWithImpl<$Res>
    implements $PhoneRenamedCopyWith<$Res> {
  _$PhoneRenamedCopyWithImpl(this._self, this._then);

  final PhoneRenamed _self;
  final $Res Function(PhoneRenamed) _then;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(PhoneRenamed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class PhonePcForgotten implements PhoneLinkEvent {
  const PhonePcForgotten({required this.id});
  

 final  String id;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhonePcForgottenCopyWith<PhonePcForgotten> get copyWith => _$PhonePcForgottenCopyWithImpl<PhonePcForgotten>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhonePcForgotten&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'PhoneLinkEvent.pcForgotten(id: $id)';
}


}

/// @nodoc
abstract mixin class $PhonePcForgottenCopyWith<$Res> implements $PhoneLinkEventCopyWith<$Res> {
  factory $PhonePcForgottenCopyWith(PhonePcForgotten value, $Res Function(PhonePcForgotten) _then) = _$PhonePcForgottenCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$PhonePcForgottenCopyWithImpl<$Res>
    implements $PhonePcForgottenCopyWith<$Res> {
  _$PhonePcForgottenCopyWithImpl(this._self, this._then);

  final PhonePcForgotten _self;
  final $Res Function(PhonePcForgotten) _then;

/// Create a copy of PhoneLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(PhonePcForgotten(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$PhoneLinkState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkState()';
}


}

/// @nodoc
class $PhoneLinkStateCopyWith<$Res>  {
$PhoneLinkStateCopyWith(PhoneLinkState _, $Res Function(PhoneLinkState) __);
}


/// Adds pattern-matching-related methods to [PhoneLinkState].
extension PhoneLinkStatePatterns on PhoneLinkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhoneLinkInitial value)?  initial,TResult Function( PhoneLinkLoading value)?  loading,TResult Function( PhoneLinkSuccess value)?  success,TResult Function( PhoneLinkError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhoneLinkInitial() when initial != null:
return initial(_that);case PhoneLinkLoading() when loading != null:
return loading(_that);case PhoneLinkSuccess() when success != null:
return success(_that);case PhoneLinkError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhoneLinkInitial value)  initial,required TResult Function( PhoneLinkLoading value)  loading,required TResult Function( PhoneLinkSuccess value)  success,required TResult Function( PhoneLinkError value)  error,}){
final _that = this;
switch (_that) {
case PhoneLinkInitial():
return initial(_that);case PhoneLinkLoading():
return loading(_that);case PhoneLinkSuccess():
return success(_that);case PhoneLinkError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhoneLinkInitial value)?  initial,TResult? Function( PhoneLinkLoading value)?  loading,TResult? Function( PhoneLinkSuccess value)?  success,TResult? Function( PhoneLinkError value)?  error,}){
final _that = this;
switch (_that) {
case PhoneLinkInitial() when initial != null:
return initial(_that);case PhoneLinkLoading() when loading != null:
return loading(_that);case PhoneLinkSuccess() when success != null:
return success(_that);case PhoneLinkError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( PhoneLinkStatusModel status)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhoneLinkInitial() when initial != null:
return initial();case PhoneLinkLoading() when loading != null:
return loading();case PhoneLinkSuccess() when success != null:
return success(_that.status);case PhoneLinkError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( PhoneLinkStatusModel status)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case PhoneLinkInitial():
return initial();case PhoneLinkLoading():
return loading();case PhoneLinkSuccess():
return success(_that.status);case PhoneLinkError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( PhoneLinkStatusModel status)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case PhoneLinkInitial() when initial != null:
return initial();case PhoneLinkLoading() when loading != null:
return loading();case PhoneLinkSuccess() when success != null:
return success(_that.status);case PhoneLinkError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class PhoneLinkInitial implements PhoneLinkState {
  const PhoneLinkInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkState.initial()';
}


}




/// @nodoc


class PhoneLinkLoading implements PhoneLinkState {
  const PhoneLinkLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'PhoneLinkState.loading()';
}


}




/// @nodoc


class PhoneLinkSuccess implements PhoneLinkState {
  const PhoneLinkSuccess({required this.status});
  

 final  PhoneLinkStatusModel status;

/// Create a copy of PhoneLinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneLinkSuccessCopyWith<PhoneLinkSuccess> get copyWith => _$PhoneLinkSuccessCopyWithImpl<PhoneLinkSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkSuccess&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'PhoneLinkState.success(status: $status)';
}


}

/// @nodoc
abstract mixin class $PhoneLinkSuccessCopyWith<$Res> implements $PhoneLinkStateCopyWith<$Res> {
  factory $PhoneLinkSuccessCopyWith(PhoneLinkSuccess value, $Res Function(PhoneLinkSuccess) _then) = _$PhoneLinkSuccessCopyWithImpl;
@useResult
$Res call({
 PhoneLinkStatusModel status
});


$PhoneLinkStatusModelCopyWith<$Res> get status;

}
/// @nodoc
class _$PhoneLinkSuccessCopyWithImpl<$Res>
    implements $PhoneLinkSuccessCopyWith<$Res> {
  _$PhoneLinkSuccessCopyWithImpl(this._self, this._then);

  final PhoneLinkSuccess _self;
  final $Res Function(PhoneLinkSuccess) _then;

/// Create a copy of PhoneLinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(PhoneLinkSuccess(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PhoneLinkStatusModel,
  ));
}

/// Create a copy of PhoneLinkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhoneLinkStatusModelCopyWith<$Res> get status {
  
  return $PhoneLinkStatusModelCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

/// @nodoc


class PhoneLinkError implements PhoneLinkState {
  const PhoneLinkError({required this.error});
  

 final  String error;

/// Create a copy of PhoneLinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneLinkErrorCopyWith<PhoneLinkError> get copyWith => _$PhoneLinkErrorCopyWithImpl<PhoneLinkError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'PhoneLinkState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $PhoneLinkErrorCopyWith<$Res> implements $PhoneLinkStateCopyWith<$Res> {
  factory $PhoneLinkErrorCopyWith(PhoneLinkError value, $Res Function(PhoneLinkError) _then) = _$PhoneLinkErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$PhoneLinkErrorCopyWithImpl<$Res>
    implements $PhoneLinkErrorCopyWith<$Res> {
  _$PhoneLinkErrorCopyWithImpl(this._self, this._then);

  final PhoneLinkError _self;
  final $Res Function(PhoneLinkError) _then;

/// Create a copy of PhoneLinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(PhoneLinkError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
