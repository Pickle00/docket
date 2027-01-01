// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_place_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeskPlaceEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskPlaceEvent()';
}


}

/// @nodoc
class $DeskPlaceEventCopyWith<$Res>  {
$DeskPlaceEventCopyWith(DeskPlaceEvent _, $Res Function(DeskPlaceEvent) __);
}


/// Adds pattern-matching-related methods to [DeskPlaceEvent].
extension DeskPlaceEventPatterns on DeskPlaceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeskPlaceStarted value)?  started,TResult Function( DeskPlaceMoved value)?  moved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeskPlaceStarted() when started != null:
return started(_that);case DeskPlaceMoved() when moved != null:
return moved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeskPlaceStarted value)  started,required TResult Function( DeskPlaceMoved value)  moved,}){
final _that = this;
switch (_that) {
case DeskPlaceStarted():
return started(_that);case DeskPlaceMoved():
return moved(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeskPlaceStarted value)?  started,TResult? Function( DeskPlaceMoved value)?  moved,}){
final _that = this;
switch (_that) {
case DeskPlaceStarted() when started != null:
return started(_that);case DeskPlaceMoved() when moved != null:
return moved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DeskPanel panel,  int page)?  moved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeskPlaceStarted() when started != null:
return started();case DeskPlaceMoved() when moved != null:
return moved(_that.panel,_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DeskPanel panel,  int page)  moved,}) {final _that = this;
switch (_that) {
case DeskPlaceStarted():
return started();case DeskPlaceMoved():
return moved(_that.panel,_that.page);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DeskPanel panel,  int page)?  moved,}) {final _that = this;
switch (_that) {
case DeskPlaceStarted() when started != null:
return started();case DeskPlaceMoved() when moved != null:
return moved(_that.panel,_that.page);case _:
  return null;

}
}

}

/// @nodoc


class DeskPlaceStarted implements DeskPlaceEvent {
  const DeskPlaceStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskPlaceEvent.started()';
}


}




/// @nodoc


class DeskPlaceMoved implements DeskPlaceEvent {
  const DeskPlaceMoved({required this.panel, required this.page});
  

 final  DeskPanel panel;
 final  int page;

/// Create a copy of DeskPlaceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskPlaceMovedCopyWith<DeskPlaceMoved> get copyWith => _$DeskPlaceMovedCopyWithImpl<DeskPlaceMoved>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceMoved&&(identical(other.panel, panel) || other.panel == panel)&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode => Object.hash(runtimeType,panel,page);

@override
String toString() {
  return 'DeskPlaceEvent.moved(panel: $panel, page: $page)';
}


}

/// @nodoc
abstract mixin class $DeskPlaceMovedCopyWith<$Res> implements $DeskPlaceEventCopyWith<$Res> {
  factory $DeskPlaceMovedCopyWith(DeskPlaceMoved value, $Res Function(DeskPlaceMoved) _then) = _$DeskPlaceMovedCopyWithImpl;
@useResult
$Res call({
 DeskPanel panel, int page
});




}
/// @nodoc
class _$DeskPlaceMovedCopyWithImpl<$Res>
    implements $DeskPlaceMovedCopyWith<$Res> {
  _$DeskPlaceMovedCopyWithImpl(this._self, this._then);

  final DeskPlaceMoved _self;
  final $Res Function(DeskPlaceMoved) _then;

/// Create a copy of DeskPlaceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? panel = null,Object? page = null,}) {
  return _then(DeskPlaceMoved(
panel: null == panel ? _self.panel : panel // ignore: cast_nullable_to_non_nullable
as DeskPanel,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DeskPlaceState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskPlaceState()';
}


}

/// @nodoc
class $DeskPlaceStateCopyWith<$Res>  {
$DeskPlaceStateCopyWith(DeskPlaceState _, $Res Function(DeskPlaceState) __);
}


/// Adds pattern-matching-related methods to [DeskPlaceState].
extension DeskPlaceStatePatterns on DeskPlaceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeskPlaceInitial value)?  initial,TResult Function( DeskPlaceLoading value)?  loading,TResult Function( DeskPlaceSuccess value)?  success,TResult Function( DeskPlaceError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeskPlaceInitial() when initial != null:
return initial(_that);case DeskPlaceLoading() when loading != null:
return loading(_that);case DeskPlaceSuccess() when success != null:
return success(_that);case DeskPlaceError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeskPlaceInitial value)  initial,required TResult Function( DeskPlaceLoading value)  loading,required TResult Function( DeskPlaceSuccess value)  success,required TResult Function( DeskPlaceError value)  error,}){
final _that = this;
switch (_that) {
case DeskPlaceInitial():
return initial(_that);case DeskPlaceLoading():
return loading(_that);case DeskPlaceSuccess():
return success(_that);case DeskPlaceError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeskPlaceInitial value)?  initial,TResult? Function( DeskPlaceLoading value)?  loading,TResult? Function( DeskPlaceSuccess value)?  success,TResult? Function( DeskPlaceError value)?  error,}){
final _that = this;
switch (_that) {
case DeskPlaceInitial() when initial != null:
return initial(_that);case DeskPlaceLoading() when loading != null:
return loading(_that);case DeskPlaceSuccess() when success != null:
return success(_that);case DeskPlaceError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DeskPlaceModel place)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeskPlaceInitial() when initial != null:
return initial();case DeskPlaceLoading() when loading != null:
return loading();case DeskPlaceSuccess() when success != null:
return success(_that.place);case DeskPlaceError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DeskPlaceModel place)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case DeskPlaceInitial():
return initial();case DeskPlaceLoading():
return loading();case DeskPlaceSuccess():
return success(_that.place);case DeskPlaceError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DeskPlaceModel place)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case DeskPlaceInitial() when initial != null:
return initial();case DeskPlaceLoading() when loading != null:
return loading();case DeskPlaceSuccess() when success != null:
return success(_that.place);case DeskPlaceError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DeskPlaceInitial implements DeskPlaceState {
  const DeskPlaceInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskPlaceState.initial()';
}


}




/// @nodoc


class DeskPlaceLoading implements DeskPlaceState {
  const DeskPlaceLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskPlaceState.loading()';
}


}




/// @nodoc


class DeskPlaceSuccess implements DeskPlaceState {
  const DeskPlaceSuccess({required this.place});
  

 final  DeskPlaceModel place;

/// Create a copy of DeskPlaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskPlaceSuccessCopyWith<DeskPlaceSuccess> get copyWith => _$DeskPlaceSuccessCopyWithImpl<DeskPlaceSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceSuccess&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode => Object.hash(runtimeType,place);

@override
String toString() {
  return 'DeskPlaceState.success(place: $place)';
}


}

/// @nodoc
abstract mixin class $DeskPlaceSuccessCopyWith<$Res> implements $DeskPlaceStateCopyWith<$Res> {
  factory $DeskPlaceSuccessCopyWith(DeskPlaceSuccess value, $Res Function(DeskPlaceSuccess) _then) = _$DeskPlaceSuccessCopyWithImpl;
@useResult
$Res call({
 DeskPlaceModel place
});


$DeskPlaceModelCopyWith<$Res> get place;

}
/// @nodoc
class _$DeskPlaceSuccessCopyWithImpl<$Res>
    implements $DeskPlaceSuccessCopyWith<$Res> {
  _$DeskPlaceSuccessCopyWithImpl(this._self, this._then);

  final DeskPlaceSuccess _self;
  final $Res Function(DeskPlaceSuccess) _then;

/// Create a copy of DeskPlaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? place = null,}) {
  return _then(DeskPlaceSuccess(
place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as DeskPlaceModel,
  ));
}

/// Create a copy of DeskPlaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeskPlaceModelCopyWith<$Res> get place {
  
  return $DeskPlaceModelCopyWith<$Res>(_self.place, (value) {
    return _then(_self.copyWith(place: value));
  });
}
}

/// @nodoc


class DeskPlaceError implements DeskPlaceState {
  const DeskPlaceError({required this.error});
  

 final  String error;

/// Create a copy of DeskPlaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskPlaceErrorCopyWith<DeskPlaceError> get copyWith => _$DeskPlaceErrorCopyWithImpl<DeskPlaceError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DeskPlaceState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $DeskPlaceErrorCopyWith<$Res> implements $DeskPlaceStateCopyWith<$Res> {
  factory $DeskPlaceErrorCopyWith(DeskPlaceError value, $Res Function(DeskPlaceError) _then) = _$DeskPlaceErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$DeskPlaceErrorCopyWithImpl<$Res>
    implements $DeskPlaceErrorCopyWith<$Res> {
  _$DeskPlaceErrorCopyWithImpl(this._self, this._then);

  final DeskPlaceError _self;
  final $Res Function(DeskPlaceError) _then;

/// Create a copy of DeskPlaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DeskPlaceError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
