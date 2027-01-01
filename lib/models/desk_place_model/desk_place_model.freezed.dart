// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_place_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeskPlaceModel {

 Map<DeskPanel, int> get pages;
/// Create a copy of DeskPlaceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskPlaceModelCopyWith<DeskPlaceModel> get copyWith => _$DeskPlaceModelCopyWithImpl<DeskPlaceModel>(this as DeskPlaceModel, _$identity);

  /// Serializes this DeskPlaceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskPlaceModel&&const DeepCollectionEquality().equals(other.pages, pages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(pages));

@override
String toString() {
  return 'DeskPlaceModel(pages: $pages)';
}


}

/// @nodoc
abstract mixin class $DeskPlaceModelCopyWith<$Res>  {
  factory $DeskPlaceModelCopyWith(DeskPlaceModel value, $Res Function(DeskPlaceModel) _then) = _$DeskPlaceModelCopyWithImpl;
@useResult
$Res call({
 Map<DeskPanel, int> pages
});




}
/// @nodoc
class _$DeskPlaceModelCopyWithImpl<$Res>
    implements $DeskPlaceModelCopyWith<$Res> {
  _$DeskPlaceModelCopyWithImpl(this._self, this._then);

  final DeskPlaceModel _self;
  final $Res Function(DeskPlaceModel) _then;

/// Create a copy of DeskPlaceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pages = null,}) {
  return _then(_self.copyWith(
pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as Map<DeskPanel, int>,
  ));
}

}


/// Adds pattern-matching-related methods to [DeskPlaceModel].
extension DeskPlaceModelPatterns on DeskPlaceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeskPlaceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeskPlaceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeskPlaceModel value)  $default,){
final _that = this;
switch (_that) {
case _DeskPlaceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeskPlaceModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeskPlaceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<DeskPanel, int> pages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeskPlaceModel() when $default != null:
return $default(_that.pages);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<DeskPanel, int> pages)  $default,) {final _that = this;
switch (_that) {
case _DeskPlaceModel():
return $default(_that.pages);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<DeskPanel, int> pages)?  $default,) {final _that = this;
switch (_that) {
case _DeskPlaceModel() when $default != null:
return $default(_that.pages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeskPlaceModel implements DeskPlaceModel {
  const _DeskPlaceModel({final  Map<DeskPanel, int> pages = const <DeskPanel, int>{}}): _pages = pages;
  factory _DeskPlaceModel.fromJson(Map<String, dynamic> json) => _$DeskPlaceModelFromJson(json);

 final  Map<DeskPanel, int> _pages;
@override@JsonKey() Map<DeskPanel, int> get pages {
  if (_pages is EqualUnmodifiableMapView) return _pages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_pages);
}


/// Create a copy of DeskPlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeskPlaceModelCopyWith<_DeskPlaceModel> get copyWith => __$DeskPlaceModelCopyWithImpl<_DeskPlaceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeskPlaceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeskPlaceModel&&const DeepCollectionEquality().equals(other._pages, _pages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_pages));

@override
String toString() {
  return 'DeskPlaceModel(pages: $pages)';
}


}

/// @nodoc
abstract mixin class _$DeskPlaceModelCopyWith<$Res> implements $DeskPlaceModelCopyWith<$Res> {
  factory _$DeskPlaceModelCopyWith(_DeskPlaceModel value, $Res Function(_DeskPlaceModel) _then) = __$DeskPlaceModelCopyWithImpl;
@override @useResult
$Res call({
 Map<DeskPanel, int> pages
});




}
/// @nodoc
class __$DeskPlaceModelCopyWithImpl<$Res>
    implements _$DeskPlaceModelCopyWith<$Res> {
  __$DeskPlaceModelCopyWithImpl(this._self, this._then);

  final _DeskPlaceModel _self;
  final $Res Function(_DeskPlaceModel) _then;

/// Create a copy of DeskPlaceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pages = null,}) {
  return _then(_DeskPlaceModel(
pages: null == pages ? _self._pages : pages // ignore: cast_nullable_to_non_nullable
as Map<DeskPanel, int>,
  ));
}


}

// dart format on
