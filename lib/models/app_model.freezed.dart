// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppUsageModel {

/// The same number the app has in the volume mixer.
 int get id; String get name;/// Percent of the whole processor.
 double get cpu; double get memoryGb;
/// Create a copy of AppUsageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppUsageModelCopyWith<AppUsageModel> get copyWith => _$AppUsageModelCopyWithImpl<AppUsageModel>(this as AppUsageModel, _$identity);

  /// Serializes this AppUsageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppUsageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cpu, cpu) || other.cpu == cpu)&&(identical(other.memoryGb, memoryGb) || other.memoryGb == memoryGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cpu,memoryGb);

@override
String toString() {
  return 'AppUsageModel(id: $id, name: $name, cpu: $cpu, memoryGb: $memoryGb)';
}


}

/// @nodoc
abstract mixin class $AppUsageModelCopyWith<$Res>  {
  factory $AppUsageModelCopyWith(AppUsageModel value, $Res Function(AppUsageModel) _then) = _$AppUsageModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, double cpu, double memoryGb
});




}
/// @nodoc
class _$AppUsageModelCopyWithImpl<$Res>
    implements $AppUsageModelCopyWith<$Res> {
  _$AppUsageModelCopyWithImpl(this._self, this._then);

  final AppUsageModel _self;
  final $Res Function(AppUsageModel) _then;

/// Create a copy of AppUsageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? cpu = null,Object? memoryGb = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cpu: null == cpu ? _self.cpu : cpu // ignore: cast_nullable_to_non_nullable
as double,memoryGb: null == memoryGb ? _self.memoryGb : memoryGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AppUsageModel].
extension AppUsageModelPatterns on AppUsageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppUsageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppUsageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppUsageModel value)  $default,){
final _that = this;
switch (_that) {
case _AppUsageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppUsageModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppUsageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  double cpu,  double memoryGb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppUsageModel() when $default != null:
return $default(_that.id,_that.name,_that.cpu,_that.memoryGb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  double cpu,  double memoryGb)  $default,) {final _that = this;
switch (_that) {
case _AppUsageModel():
return $default(_that.id,_that.name,_that.cpu,_that.memoryGb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  double cpu,  double memoryGb)?  $default,) {final _that = this;
switch (_that) {
case _AppUsageModel() when $default != null:
return $default(_that.id,_that.name,_that.cpu,_that.memoryGb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppUsageModel implements AppUsageModel {
  const _AppUsageModel({required this.id, required this.name, required this.cpu, required this.memoryGb});
  factory _AppUsageModel.fromJson(Map<String, dynamic> json) => _$AppUsageModelFromJson(json);

/// The same number the app has in the volume mixer.
@override final  int id;
@override final  String name;
/// Percent of the whole processor.
@override final  double cpu;
@override final  double memoryGb;

/// Create a copy of AppUsageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppUsageModelCopyWith<_AppUsageModel> get copyWith => __$AppUsageModelCopyWithImpl<_AppUsageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppUsageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppUsageModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.cpu, cpu) || other.cpu == cpu)&&(identical(other.memoryGb, memoryGb) || other.memoryGb == memoryGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,cpu,memoryGb);

@override
String toString() {
  return 'AppUsageModel(id: $id, name: $name, cpu: $cpu, memoryGb: $memoryGb)';
}


}

/// @nodoc
abstract mixin class _$AppUsageModelCopyWith<$Res> implements $AppUsageModelCopyWith<$Res> {
  factory _$AppUsageModelCopyWith(_AppUsageModel value, $Res Function(_AppUsageModel) _then) = __$AppUsageModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, double cpu, double memoryGb
});




}
/// @nodoc
class __$AppUsageModelCopyWithImpl<$Res>
    implements _$AppUsageModelCopyWith<$Res> {
  __$AppUsageModelCopyWithImpl(this._self, this._then);

  final _AppUsageModel _self;
  final $Res Function(_AppUsageModel) _then;

/// Create a copy of AppUsageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? cpu = null,Object? memoryGb = null,}) {
  return _then(_AppUsageModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,cpu: null == cpu ? _self.cpu : cpu // ignore: cast_nullable_to_non_nullable
as double,memoryGb: null == memoryGb ? _self.memoryGb : memoryGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$AppIconModel {

 Uint8List get png; int get color;
/// Create a copy of AppIconModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppIconModelCopyWith<AppIconModel> get copyWith => _$AppIconModelCopyWithImpl<AppIconModel>(this as AppIconModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppIconModel&&const DeepCollectionEquality().equals(other.png, png)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(png),color);

@override
String toString() {
  return 'AppIconModel(png: $png, color: $color)';
}


}

/// @nodoc
abstract mixin class $AppIconModelCopyWith<$Res>  {
  factory $AppIconModelCopyWith(AppIconModel value, $Res Function(AppIconModel) _then) = _$AppIconModelCopyWithImpl;
@useResult
$Res call({
 Uint8List png, int color
});




}
/// @nodoc
class _$AppIconModelCopyWithImpl<$Res>
    implements $AppIconModelCopyWith<$Res> {
  _$AppIconModelCopyWithImpl(this._self, this._then);

  final AppIconModel _self;
  final $Res Function(AppIconModel) _then;

/// Create a copy of AppIconModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? png = null,Object? color = null,}) {
  return _then(_self.copyWith(
png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
as Uint8List,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppIconModel].
extension AppIconModelPatterns on AppIconModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppIconModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppIconModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppIconModel value)  $default,){
final _that = this;
switch (_that) {
case _AppIconModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppIconModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppIconModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uint8List png,  int color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppIconModel() when $default != null:
return $default(_that.png,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uint8List png,  int color)  $default,) {final _that = this;
switch (_that) {
case _AppIconModel():
return $default(_that.png,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uint8List png,  int color)?  $default,) {final _that = this;
switch (_that) {
case _AppIconModel() when $default != null:
return $default(_that.png,_that.color);case _:
  return null;

}
}

}

/// @nodoc


class _AppIconModel implements AppIconModel {
  const _AppIconModel({required this.png, required this.color});
  

@override final  Uint8List png;
@override final  int color;

/// Create a copy of AppIconModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppIconModelCopyWith<_AppIconModel> get copyWith => __$AppIconModelCopyWithImpl<_AppIconModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppIconModel&&const DeepCollectionEquality().equals(other.png, png)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(png),color);

@override
String toString() {
  return 'AppIconModel(png: $png, color: $color)';
}


}

/// @nodoc
abstract mixin class _$AppIconModelCopyWith<$Res> implements $AppIconModelCopyWith<$Res> {
  factory _$AppIconModelCopyWith(_AppIconModel value, $Res Function(_AppIconModel) _then) = __$AppIconModelCopyWithImpl;
@override @useResult
$Res call({
 Uint8List png, int color
});




}
/// @nodoc
class __$AppIconModelCopyWithImpl<$Res>
    implements _$AppIconModelCopyWith<$Res> {
  __$AppIconModelCopyWithImpl(this._self, this._then);

  final _AppIconModel _self;
  final $Res Function(_AppIconModel) _then;

/// Create a copy of AppIconModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? png = null,Object? color = null,}) {
  return _then(_AppIconModel(
png: null == png ? _self.png : png // ignore: cast_nullable_to_non_nullable
as Uint8List,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
