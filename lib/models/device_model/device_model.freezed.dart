// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhoneIdentityModel {

 String get id; String get name; String get certificatePem; String get privateKeyPem;
/// Create a copy of PhoneIdentityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneIdentityModelCopyWith<PhoneIdentityModel> get copyWith => _$PhoneIdentityModelCopyWithImpl<PhoneIdentityModel>(this as PhoneIdentityModel, _$identity);

  /// Serializes this PhoneIdentityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneIdentityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.certificatePem, certificatePem) || other.certificatePem == certificatePem)&&(identical(other.privateKeyPem, privateKeyPem) || other.privateKeyPem == privateKeyPem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,certificatePem,privateKeyPem);

@override
String toString() {
  return 'PhoneIdentityModel(id: $id, name: $name, certificatePem: $certificatePem, privateKeyPem: $privateKeyPem)';
}


}

/// @nodoc
abstract mixin class $PhoneIdentityModelCopyWith<$Res>  {
  factory $PhoneIdentityModelCopyWith(PhoneIdentityModel value, $Res Function(PhoneIdentityModel) _then) = _$PhoneIdentityModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String certificatePem, String privateKeyPem
});




}
/// @nodoc
class _$PhoneIdentityModelCopyWithImpl<$Res>
    implements $PhoneIdentityModelCopyWith<$Res> {
  _$PhoneIdentityModelCopyWithImpl(this._self, this._then);

  final PhoneIdentityModel _self;
  final $Res Function(PhoneIdentityModel) _then;

/// Create a copy of PhoneIdentityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? certificatePem = null,Object? privateKeyPem = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,certificatePem: null == certificatePem ? _self.certificatePem : certificatePem // ignore: cast_nullable_to_non_nullable
as String,privateKeyPem: null == privateKeyPem ? _self.privateKeyPem : privateKeyPem // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PhoneIdentityModel].
extension PhoneIdentityModelPatterns on PhoneIdentityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhoneIdentityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhoneIdentityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhoneIdentityModel value)  $default,){
final _that = this;
switch (_that) {
case _PhoneIdentityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhoneIdentityModel value)?  $default,){
final _that = this;
switch (_that) {
case _PhoneIdentityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String certificatePem,  String privateKeyPem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhoneIdentityModel() when $default != null:
return $default(_that.id,_that.name,_that.certificatePem,_that.privateKeyPem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String certificatePem,  String privateKeyPem)  $default,) {final _that = this;
switch (_that) {
case _PhoneIdentityModel():
return $default(_that.id,_that.name,_that.certificatePem,_that.privateKeyPem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String certificatePem,  String privateKeyPem)?  $default,) {final _that = this;
switch (_that) {
case _PhoneIdentityModel() when $default != null:
return $default(_that.id,_that.name,_that.certificatePem,_that.privateKeyPem);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhoneIdentityModel implements PhoneIdentityModel {
  const _PhoneIdentityModel({required this.id, required this.name, required this.certificatePem, required this.privateKeyPem});
  factory _PhoneIdentityModel.fromJson(Map<String, dynamic> json) => _$PhoneIdentityModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String certificatePem;
@override final  String privateKeyPem;

/// Create a copy of PhoneIdentityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneIdentityModelCopyWith<_PhoneIdentityModel> get copyWith => __$PhoneIdentityModelCopyWithImpl<_PhoneIdentityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhoneIdentityModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneIdentityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.certificatePem, certificatePem) || other.certificatePem == certificatePem)&&(identical(other.privateKeyPem, privateKeyPem) || other.privateKeyPem == privateKeyPem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,certificatePem,privateKeyPem);

@override
String toString() {
  return 'PhoneIdentityModel(id: $id, name: $name, certificatePem: $certificatePem, privateKeyPem: $privateKeyPem)';
}


}

/// @nodoc
abstract mixin class _$PhoneIdentityModelCopyWith<$Res> implements $PhoneIdentityModelCopyWith<$Res> {
  factory _$PhoneIdentityModelCopyWith(_PhoneIdentityModel value, $Res Function(_PhoneIdentityModel) _then) = __$PhoneIdentityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String certificatePem, String privateKeyPem
});




}
/// @nodoc
class __$PhoneIdentityModelCopyWithImpl<$Res>
    implements _$PhoneIdentityModelCopyWith<$Res> {
  __$PhoneIdentityModelCopyWithImpl(this._self, this._then);

  final _PhoneIdentityModel _self;
  final $Res Function(_PhoneIdentityModel) _then;

/// Create a copy of PhoneIdentityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? certificatePem = null,Object? privateKeyPem = null,}) {
  return _then(_PhoneIdentityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,certificatePem: null == certificatePem ? _self.certificatePem : certificatePem // ignore: cast_nullable_to_non_nullable
as String,privateKeyPem: null == privateKeyPem ? _self.privateKeyPem : privateKeyPem // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PcIdentityModel {

 String get id; String get name; String get keySeed;
/// Create a copy of PcIdentityModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PcIdentityModelCopyWith<PcIdentityModel> get copyWith => _$PcIdentityModelCopyWithImpl<PcIdentityModel>(this as PcIdentityModel, _$identity);

  /// Serializes this PcIdentityModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PcIdentityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.keySeed, keySeed) || other.keySeed == keySeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,keySeed);

@override
String toString() {
  return 'PcIdentityModel(id: $id, name: $name, keySeed: $keySeed)';
}


}

/// @nodoc
abstract mixin class $PcIdentityModelCopyWith<$Res>  {
  factory $PcIdentityModelCopyWith(PcIdentityModel value, $Res Function(PcIdentityModel) _then) = _$PcIdentityModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String keySeed
});




}
/// @nodoc
class _$PcIdentityModelCopyWithImpl<$Res>
    implements $PcIdentityModelCopyWith<$Res> {
  _$PcIdentityModelCopyWithImpl(this._self, this._then);

  final PcIdentityModel _self;
  final $Res Function(PcIdentityModel) _then;

/// Create a copy of PcIdentityModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? keySeed = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,keySeed: null == keySeed ? _self.keySeed : keySeed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PcIdentityModel].
extension PcIdentityModelPatterns on PcIdentityModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PcIdentityModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PcIdentityModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PcIdentityModel value)  $default,){
final _that = this;
switch (_that) {
case _PcIdentityModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PcIdentityModel value)?  $default,){
final _that = this;
switch (_that) {
case _PcIdentityModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String keySeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PcIdentityModel() when $default != null:
return $default(_that.id,_that.name,_that.keySeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String keySeed)  $default,) {final _that = this;
switch (_that) {
case _PcIdentityModel():
return $default(_that.id,_that.name,_that.keySeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String keySeed)?  $default,) {final _that = this;
switch (_that) {
case _PcIdentityModel() when $default != null:
return $default(_that.id,_that.name,_that.keySeed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PcIdentityModel implements PcIdentityModel {
  const _PcIdentityModel({required this.id, required this.name, required this.keySeed});
  factory _PcIdentityModel.fromJson(Map<String, dynamic> json) => _$PcIdentityModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String keySeed;

/// Create a copy of PcIdentityModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PcIdentityModelCopyWith<_PcIdentityModel> get copyWith => __$PcIdentityModelCopyWithImpl<_PcIdentityModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PcIdentityModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PcIdentityModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.keySeed, keySeed) || other.keySeed == keySeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,keySeed);

@override
String toString() {
  return 'PcIdentityModel(id: $id, name: $name, keySeed: $keySeed)';
}


}

/// @nodoc
abstract mixin class _$PcIdentityModelCopyWith<$Res> implements $PcIdentityModelCopyWith<$Res> {
  factory _$PcIdentityModelCopyWith(_PcIdentityModel value, $Res Function(_PcIdentityModel) _then) = __$PcIdentityModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String keySeed
});




}
/// @nodoc
class __$PcIdentityModelCopyWithImpl<$Res>
    implements _$PcIdentityModelCopyWith<$Res> {
  __$PcIdentityModelCopyWithImpl(this._self, this._then);

  final _PcIdentityModel _self;
  final $Res Function(_PcIdentityModel) _then;

/// Create a copy of PcIdentityModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? keySeed = null,}) {
  return _then(_PcIdentityModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,keySeed: null == keySeed ? _self.keySeed : keySeed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PairedPcModel {

 String get id; String get name; String get publicKey;
/// Create a copy of PairedPcModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairedPcModelCopyWith<PairedPcModel> get copyWith => _$PairedPcModelCopyWithImpl<PairedPcModel>(this as PairedPcModel, _$identity);

  /// Serializes this PairedPcModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PairedPcModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,publicKey);

@override
String toString() {
  return 'PairedPcModel(id: $id, name: $name, publicKey: $publicKey)';
}


}

/// @nodoc
abstract mixin class $PairedPcModelCopyWith<$Res>  {
  factory $PairedPcModelCopyWith(PairedPcModel value, $Res Function(PairedPcModel) _then) = _$PairedPcModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String publicKey
});




}
/// @nodoc
class _$PairedPcModelCopyWithImpl<$Res>
    implements $PairedPcModelCopyWith<$Res> {
  _$PairedPcModelCopyWithImpl(this._self, this._then);

  final PairedPcModel _self;
  final $Res Function(PairedPcModel) _then;

/// Create a copy of PairedPcModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? publicKey = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PairedPcModel].
extension PairedPcModelPatterns on PairedPcModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PairedPcModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PairedPcModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PairedPcModel value)  $default,){
final _that = this;
switch (_that) {
case _PairedPcModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PairedPcModel value)?  $default,){
final _that = this;
switch (_that) {
case _PairedPcModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String publicKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PairedPcModel() when $default != null:
return $default(_that.id,_that.name,_that.publicKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String publicKey)  $default,) {final _that = this;
switch (_that) {
case _PairedPcModel():
return $default(_that.id,_that.name,_that.publicKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String publicKey)?  $default,) {final _that = this;
switch (_that) {
case _PairedPcModel() when $default != null:
return $default(_that.id,_that.name,_that.publicKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PairedPcModel implements PairedPcModel {
  const _PairedPcModel({required this.id, required this.name, required this.publicKey});
  factory _PairedPcModel.fromJson(Map<String, dynamic> json) => _$PairedPcModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String publicKey;

/// Create a copy of PairedPcModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PairedPcModelCopyWith<_PairedPcModel> get copyWith => __$PairedPcModelCopyWithImpl<_PairedPcModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PairedPcModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PairedPcModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,publicKey);

@override
String toString() {
  return 'PairedPcModel(id: $id, name: $name, publicKey: $publicKey)';
}


}

/// @nodoc
abstract mixin class _$PairedPcModelCopyWith<$Res> implements $PairedPcModelCopyWith<$Res> {
  factory _$PairedPcModelCopyWith(_PairedPcModel value, $Res Function(_PairedPcModel) _then) = __$PairedPcModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String publicKey
});




}
/// @nodoc
class __$PairedPcModelCopyWithImpl<$Res>
    implements _$PairedPcModelCopyWith<$Res> {
  __$PairedPcModelCopyWithImpl(this._self, this._then);

  final _PairedPcModel _self;
  final $Res Function(_PairedPcModel) _then;

/// Create a copy of PairedPcModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? publicKey = null,}) {
  return _then(_PairedPcModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PairedPhoneModel {

 String get id; String get name; String get fingerprint; String get host; int get port; bool get autoConnect; DateTime get lastConnected;
/// Create a copy of PairedPhoneModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairedPhoneModelCopyWith<PairedPhoneModel> get copyWith => _$PairedPhoneModelCopyWithImpl<PairedPhoneModel>(this as PairedPhoneModel, _$identity);

  /// Serializes this PairedPhoneModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PairedPhoneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint)&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.autoConnect, autoConnect) || other.autoConnect == autoConnect)&&(identical(other.lastConnected, lastConnected) || other.lastConnected == lastConnected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,fingerprint,host,port,autoConnect,lastConnected);

@override
String toString() {
  return 'PairedPhoneModel(id: $id, name: $name, fingerprint: $fingerprint, host: $host, port: $port, autoConnect: $autoConnect, lastConnected: $lastConnected)';
}


}

/// @nodoc
abstract mixin class $PairedPhoneModelCopyWith<$Res>  {
  factory $PairedPhoneModelCopyWith(PairedPhoneModel value, $Res Function(PairedPhoneModel) _then) = _$PairedPhoneModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String fingerprint, String host, int port, bool autoConnect, DateTime lastConnected
});




}
/// @nodoc
class _$PairedPhoneModelCopyWithImpl<$Res>
    implements $PairedPhoneModelCopyWith<$Res> {
  _$PairedPhoneModelCopyWithImpl(this._self, this._then);

  final PairedPhoneModel _self;
  final $Res Function(PairedPhoneModel) _then;

/// Create a copy of PairedPhoneModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? fingerprint = null,Object? host = null,Object? port = null,Object? autoConnect = null,Object? lastConnected = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fingerprint: null == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,autoConnect: null == autoConnect ? _self.autoConnect : autoConnect // ignore: cast_nullable_to_non_nullable
as bool,lastConnected: null == lastConnected ? _self.lastConnected : lastConnected // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PairedPhoneModel].
extension PairedPhoneModelPatterns on PairedPhoneModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PairedPhoneModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PairedPhoneModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PairedPhoneModel value)  $default,){
final _that = this;
switch (_that) {
case _PairedPhoneModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PairedPhoneModel value)?  $default,){
final _that = this;
switch (_that) {
case _PairedPhoneModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String fingerprint,  String host,  int port,  bool autoConnect,  DateTime lastConnected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PairedPhoneModel() when $default != null:
return $default(_that.id,_that.name,_that.fingerprint,_that.host,_that.port,_that.autoConnect,_that.lastConnected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String fingerprint,  String host,  int port,  bool autoConnect,  DateTime lastConnected)  $default,) {final _that = this;
switch (_that) {
case _PairedPhoneModel():
return $default(_that.id,_that.name,_that.fingerprint,_that.host,_that.port,_that.autoConnect,_that.lastConnected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String fingerprint,  String host,  int port,  bool autoConnect,  DateTime lastConnected)?  $default,) {final _that = this;
switch (_that) {
case _PairedPhoneModel() when $default != null:
return $default(_that.id,_that.name,_that.fingerprint,_that.host,_that.port,_that.autoConnect,_that.lastConnected);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PairedPhoneModel implements PairedPhoneModel {
  const _PairedPhoneModel({required this.id, required this.name, required this.fingerprint, required this.host, required this.port, required this.autoConnect, required this.lastConnected});
  factory _PairedPhoneModel.fromJson(Map<String, dynamic> json) => _$PairedPhoneModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String fingerprint;
@override final  String host;
@override final  int port;
@override final  bool autoConnect;
@override final  DateTime lastConnected;

/// Create a copy of PairedPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PairedPhoneModelCopyWith<_PairedPhoneModel> get copyWith => __$PairedPhoneModelCopyWithImpl<_PairedPhoneModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PairedPhoneModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PairedPhoneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint)&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.autoConnect, autoConnect) || other.autoConnect == autoConnect)&&(identical(other.lastConnected, lastConnected) || other.lastConnected == lastConnected));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,fingerprint,host,port,autoConnect,lastConnected);

@override
String toString() {
  return 'PairedPhoneModel(id: $id, name: $name, fingerprint: $fingerprint, host: $host, port: $port, autoConnect: $autoConnect, lastConnected: $lastConnected)';
}


}

/// @nodoc
abstract mixin class _$PairedPhoneModelCopyWith<$Res> implements $PairedPhoneModelCopyWith<$Res> {
  factory _$PairedPhoneModelCopyWith(_PairedPhoneModel value, $Res Function(_PairedPhoneModel) _then) = __$PairedPhoneModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String fingerprint, String host, int port, bool autoConnect, DateTime lastConnected
});




}
/// @nodoc
class __$PairedPhoneModelCopyWithImpl<$Res>
    implements _$PairedPhoneModelCopyWith<$Res> {
  __$PairedPhoneModelCopyWithImpl(this._self, this._then);

  final _PairedPhoneModel _self;
  final $Res Function(_PairedPhoneModel) _then;

/// Create a copy of PairedPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? fingerprint = null,Object? host = null,Object? port = null,Object? autoConnect = null,Object? lastConnected = null,}) {
  return _then(_PairedPhoneModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fingerprint: null == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,autoConnect: null == autoConnect ? _self.autoConnect : autoConnect // ignore: cast_nullable_to_non_nullable
as bool,lastConnected: null == lastConnected ? _self.lastConnected : lastConnected // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$DiscoveredPhoneModel {

 String get id; String get host; int get port; String? get name;
/// Create a copy of DiscoveredPhoneModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveredPhoneModelCopyWith<DiscoveredPhoneModel> get copyWith => _$DiscoveredPhoneModelCopyWithImpl<DiscoveredPhoneModel>(this as DiscoveredPhoneModel, _$identity);

  /// Serializes this DiscoveredPhoneModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveredPhoneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,host,port,name);

@override
String toString() {
  return 'DiscoveredPhoneModel(id: $id, host: $host, port: $port, name: $name)';
}


}

/// @nodoc
abstract mixin class $DiscoveredPhoneModelCopyWith<$Res>  {
  factory $DiscoveredPhoneModelCopyWith(DiscoveredPhoneModel value, $Res Function(DiscoveredPhoneModel) _then) = _$DiscoveredPhoneModelCopyWithImpl;
@useResult
$Res call({
 String id, String host, int port, String? name
});




}
/// @nodoc
class _$DiscoveredPhoneModelCopyWithImpl<$Res>
    implements $DiscoveredPhoneModelCopyWith<$Res> {
  _$DiscoveredPhoneModelCopyWithImpl(this._self, this._then);

  final DiscoveredPhoneModel _self;
  final $Res Function(DiscoveredPhoneModel) _then;

/// Create a copy of DiscoveredPhoneModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? host = null,Object? port = null,Object? name = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoveredPhoneModel].
extension DiscoveredPhoneModelPatterns on DiscoveredPhoneModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveredPhoneModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveredPhoneModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveredPhoneModel value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveredPhoneModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveredPhoneModel value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveredPhoneModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String host,  int port,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveredPhoneModel() when $default != null:
return $default(_that.id,_that.host,_that.port,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String host,  int port,  String? name)  $default,) {final _that = this;
switch (_that) {
case _DiscoveredPhoneModel():
return $default(_that.id,_that.host,_that.port,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String host,  int port,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveredPhoneModel() when $default != null:
return $default(_that.id,_that.host,_that.port,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiscoveredPhoneModel implements DiscoveredPhoneModel {
  const _DiscoveredPhoneModel({required this.id, required this.host, required this.port, this.name});
  factory _DiscoveredPhoneModel.fromJson(Map<String, dynamic> json) => _$DiscoveredPhoneModelFromJson(json);

@override final  String id;
@override final  String host;
@override final  int port;
@override final  String? name;

/// Create a copy of DiscoveredPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveredPhoneModelCopyWith<_DiscoveredPhoneModel> get copyWith => __$DiscoveredPhoneModelCopyWithImpl<_DiscoveredPhoneModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiscoveredPhoneModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveredPhoneModel&&(identical(other.id, id) || other.id == id)&&(identical(other.host, host) || other.host == host)&&(identical(other.port, port) || other.port == port)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,host,port,name);

@override
String toString() {
  return 'DiscoveredPhoneModel(id: $id, host: $host, port: $port, name: $name)';
}


}

/// @nodoc
abstract mixin class _$DiscoveredPhoneModelCopyWith<$Res> implements $DiscoveredPhoneModelCopyWith<$Res> {
  factory _$DiscoveredPhoneModelCopyWith(_DiscoveredPhoneModel value, $Res Function(_DiscoveredPhoneModel) _then) = __$DiscoveredPhoneModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String host, int port, String? name
});




}
/// @nodoc
class __$DiscoveredPhoneModelCopyWithImpl<$Res>
    implements _$DiscoveredPhoneModelCopyWith<$Res> {
  __$DiscoveredPhoneModelCopyWithImpl(this._self, this._then);

  final _DiscoveredPhoneModel _self;
  final $Res Function(_DiscoveredPhoneModel) _then;

/// Create a copy of DiscoveredPhoneModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? host = null,Object? port = null,Object? name = freezed,}) {
  return _then(_DiscoveredPhoneModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,port: null == port ? _self.port : port // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
