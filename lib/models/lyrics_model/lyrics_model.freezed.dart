// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lyrics_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LyricsModel {

 LyricsKind get kind; List<LyricLineModel> get lines;
/// Create a copy of LyricsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricsModelCopyWith<LyricsModel> get copyWith => _$LyricsModelCopyWithImpl<LyricsModel>(this as LyricsModel, _$identity);

  /// Serializes this LyricsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricsModel&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.lines, lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(lines));

@override
String toString() {
  return 'LyricsModel(kind: $kind, lines: $lines)';
}


}

/// @nodoc
abstract mixin class $LyricsModelCopyWith<$Res>  {
  factory $LyricsModelCopyWith(LyricsModel value, $Res Function(LyricsModel) _then) = _$LyricsModelCopyWithImpl;
@useResult
$Res call({
 LyricsKind kind, List<LyricLineModel> lines
});




}
/// @nodoc
class _$LyricsModelCopyWithImpl<$Res>
    implements $LyricsModelCopyWith<$Res> {
  _$LyricsModelCopyWithImpl(this._self, this._then);

  final LyricsModel _self;
  final $Res Function(LyricsModel) _then;

/// Create a copy of LyricsModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? lines = null,}) {
  return _then(_self.copyWith(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LyricsKind,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<LyricLineModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricsModel].
extension LyricsModelPatterns on LyricsModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricsModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricsModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricsModel value)  $default,){
final _that = this;
switch (_that) {
case _LyricsModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricsModel value)?  $default,){
final _that = this;
switch (_that) {
case _LyricsModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LyricsKind kind,  List<LyricLineModel> lines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricsModel() when $default != null:
return $default(_that.kind,_that.lines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LyricsKind kind,  List<LyricLineModel> lines)  $default,) {final _that = this;
switch (_that) {
case _LyricsModel():
return $default(_that.kind,_that.lines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LyricsKind kind,  List<LyricLineModel> lines)?  $default,) {final _that = this;
switch (_that) {
case _LyricsModel() when $default != null:
return $default(_that.kind,_that.lines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LyricsModel implements LyricsModel {
  const _LyricsModel({required this.kind, final  List<LyricLineModel> lines = const <LyricLineModel>[]}): _lines = lines;
  factory _LyricsModel.fromJson(Map<String, dynamic> json) => _$LyricsModelFromJson(json);

@override final  LyricsKind kind;
 final  List<LyricLineModel> _lines;
@override@JsonKey() List<LyricLineModel> get lines {
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_lines);
}


/// Create a copy of LyricsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricsModelCopyWith<_LyricsModel> get copyWith => __$LyricsModelCopyWithImpl<_LyricsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LyricsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricsModel&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other._lines, _lines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_lines));

@override
String toString() {
  return 'LyricsModel(kind: $kind, lines: $lines)';
}


}

/// @nodoc
abstract mixin class _$LyricsModelCopyWith<$Res> implements $LyricsModelCopyWith<$Res> {
  factory _$LyricsModelCopyWith(_LyricsModel value, $Res Function(_LyricsModel) _then) = __$LyricsModelCopyWithImpl;
@override @useResult
$Res call({
 LyricsKind kind, List<LyricLineModel> lines
});




}
/// @nodoc
class __$LyricsModelCopyWithImpl<$Res>
    implements _$LyricsModelCopyWith<$Res> {
  __$LyricsModelCopyWithImpl(this._self, this._then);

  final _LyricsModel _self;
  final $Res Function(_LyricsModel) _then;

/// Create a copy of LyricsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? lines = null,}) {
  return _then(_LyricsModel(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as LyricsKind,lines: null == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<LyricLineModel>,
  ));
}


}


/// @nodoc
mixin _$LyricLineModel {

 String get text; int? get timeMs;
/// Create a copy of LyricLineModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricLineModelCopyWith<LyricLineModel> get copyWith => _$LyricLineModelCopyWithImpl<LyricLineModel>(this as LyricLineModel, _$identity);

  /// Serializes this LyricLineModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricLineModel&&(identical(other.text, text) || other.text == text)&&(identical(other.timeMs, timeMs) || other.timeMs == timeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,timeMs);

@override
String toString() {
  return 'LyricLineModel(text: $text, timeMs: $timeMs)';
}


}

/// @nodoc
abstract mixin class $LyricLineModelCopyWith<$Res>  {
  factory $LyricLineModelCopyWith(LyricLineModel value, $Res Function(LyricLineModel) _then) = _$LyricLineModelCopyWithImpl;
@useResult
$Res call({
 String text, int? timeMs
});




}
/// @nodoc
class _$LyricLineModelCopyWithImpl<$Res>
    implements $LyricLineModelCopyWith<$Res> {
  _$LyricLineModelCopyWithImpl(this._self, this._then);

  final LyricLineModel _self;
  final $Res Function(LyricLineModel) _then;

/// Create a copy of LyricLineModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? timeMs = freezed,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timeMs: freezed == timeMs ? _self.timeMs : timeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LyricLineModel].
extension LyricLineModelPatterns on LyricLineModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LyricLineModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LyricLineModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LyricLineModel value)  $default,){
final _that = this;
switch (_that) {
case _LyricLineModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LyricLineModel value)?  $default,){
final _that = this;
switch (_that) {
case _LyricLineModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text,  int? timeMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LyricLineModel() when $default != null:
return $default(_that.text,_that.timeMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text,  int? timeMs)  $default,) {final _that = this;
switch (_that) {
case _LyricLineModel():
return $default(_that.text,_that.timeMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text,  int? timeMs)?  $default,) {final _that = this;
switch (_that) {
case _LyricLineModel() when $default != null:
return $default(_that.text,_that.timeMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LyricLineModel implements LyricLineModel {
  const _LyricLineModel({required this.text, this.timeMs});
  factory _LyricLineModel.fromJson(Map<String, dynamic> json) => _$LyricLineModelFromJson(json);

@override final  String text;
@override final  int? timeMs;

/// Create a copy of LyricLineModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LyricLineModelCopyWith<_LyricLineModel> get copyWith => __$LyricLineModelCopyWithImpl<_LyricLineModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LyricLineModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LyricLineModel&&(identical(other.text, text) || other.text == text)&&(identical(other.timeMs, timeMs) || other.timeMs == timeMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text,timeMs);

@override
String toString() {
  return 'LyricLineModel(text: $text, timeMs: $timeMs)';
}


}

/// @nodoc
abstract mixin class _$LyricLineModelCopyWith<$Res> implements $LyricLineModelCopyWith<$Res> {
  factory _$LyricLineModelCopyWith(_LyricLineModel value, $Res Function(_LyricLineModel) _then) = __$LyricLineModelCopyWithImpl;
@override @useResult
$Res call({
 String text, int? timeMs
});




}
/// @nodoc
class __$LyricLineModelCopyWithImpl<$Res>
    implements _$LyricLineModelCopyWith<$Res> {
  __$LyricLineModelCopyWithImpl(this._self, this._then);

  final _LyricLineModel _self;
  final $Res Function(_LyricLineModel) _then;

/// Create a copy of LyricLineModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? timeMs = freezed,}) {
  return _then(_LyricLineModel(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,timeMs: freezed == timeMs ? _self.timeMs : timeMs // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
