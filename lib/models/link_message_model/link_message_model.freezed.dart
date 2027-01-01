// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_message_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkMessageModel {

 int get v; String get type; Map<String, dynamic> get data;
/// Create a copy of LinkMessageModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkMessageModelCopyWith<LinkMessageModel> get copyWith => _$LinkMessageModelCopyWithImpl<LinkMessageModel>(this as LinkMessageModel, _$identity);

  /// Serializes this LinkMessageModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkMessageModel&&(identical(other.v, v) || other.v == v)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.data, data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,v,type,const DeepCollectionEquality().hash(data));

@override
String toString() {
  return 'LinkMessageModel(v: $v, type: $type, data: $data)';
}


}

/// @nodoc
abstract mixin class $LinkMessageModelCopyWith<$Res>  {
  factory $LinkMessageModelCopyWith(LinkMessageModel value, $Res Function(LinkMessageModel) _then) = _$LinkMessageModelCopyWithImpl;
@useResult
$Res call({
 int v, String type, Map<String, dynamic> data
});




}
/// @nodoc
class _$LinkMessageModelCopyWithImpl<$Res>
    implements $LinkMessageModelCopyWith<$Res> {
  _$LinkMessageModelCopyWithImpl(this._self, this._then);

  final LinkMessageModel _self;
  final $Res Function(LinkMessageModel) _then;

/// Create a copy of LinkMessageModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? v = null,Object? type = null,Object? data = null,}) {
  return _then(_self.copyWith(
v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkMessageModel].
extension LinkMessageModelPatterns on LinkMessageModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkMessageModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkMessageModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkMessageModel value)  $default,){
final _that = this;
switch (_that) {
case _LinkMessageModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkMessageModel value)?  $default,){
final _that = this;
switch (_that) {
case _LinkMessageModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int v,  String type,  Map<String, dynamic> data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkMessageModel() when $default != null:
return $default(_that.v,_that.type,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int v,  String type,  Map<String, dynamic> data)  $default,) {final _that = this;
switch (_that) {
case _LinkMessageModel():
return $default(_that.v,_that.type,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int v,  String type,  Map<String, dynamic> data)?  $default,) {final _that = this;
switch (_that) {
case _LinkMessageModel() when $default != null:
return $default(_that.v,_that.type,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LinkMessageModel implements LinkMessageModel {
  const _LinkMessageModel({required this.v, required this.type, final  Map<String, dynamic> data = const <String, dynamic>{}}): _data = data;
  factory _LinkMessageModel.fromJson(Map<String, dynamic> json) => _$LinkMessageModelFromJson(json);

@override final  int v;
@override final  String type;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}


/// Create a copy of LinkMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkMessageModelCopyWith<_LinkMessageModel> get copyWith => __$LinkMessageModelCopyWithImpl<_LinkMessageModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LinkMessageModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkMessageModel&&(identical(other.v, v) || other.v == v)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._data, _data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,v,type,const DeepCollectionEquality().hash(_data));

@override
String toString() {
  return 'LinkMessageModel(v: $v, type: $type, data: $data)';
}


}

/// @nodoc
abstract mixin class _$LinkMessageModelCopyWith<$Res> implements $LinkMessageModelCopyWith<$Res> {
  factory _$LinkMessageModelCopyWith(_LinkMessageModel value, $Res Function(_LinkMessageModel) _then) = __$LinkMessageModelCopyWithImpl;
@override @useResult
$Res call({
 int v, String type, Map<String, dynamic> data
});




}
/// @nodoc
class __$LinkMessageModelCopyWithImpl<$Res>
    implements _$LinkMessageModelCopyWith<$Res> {
  __$LinkMessageModelCopyWithImpl(this._self, this._then);

  final _LinkMessageModel _self;
  final $Res Function(_LinkMessageModel) _then;

/// Create a copy of LinkMessageModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? v = null,Object? type = null,Object? data = null,}) {
  return _then(_LinkMessageModel(
v: null == v ? _self.v : v // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$HelloModel {

 String get phoneId; String get nonce; bool get visible; String? get name;
/// Create a copy of HelloModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelloModelCopyWith<HelloModel> get copyWith => _$HelloModelCopyWithImpl<HelloModel>(this as HelloModel, _$identity);

  /// Serializes this HelloModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelloModel&&(identical(other.phoneId, phoneId) || other.phoneId == phoneId)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phoneId,nonce,visible,name);

@override
String toString() {
  return 'HelloModel(phoneId: $phoneId, nonce: $nonce, visible: $visible, name: $name)';
}


}

/// @nodoc
abstract mixin class $HelloModelCopyWith<$Res>  {
  factory $HelloModelCopyWith(HelloModel value, $Res Function(HelloModel) _then) = _$HelloModelCopyWithImpl;
@useResult
$Res call({
 String phoneId, String nonce, bool visible, String? name
});




}
/// @nodoc
class _$HelloModelCopyWithImpl<$Res>
    implements $HelloModelCopyWith<$Res> {
  _$HelloModelCopyWithImpl(this._self, this._then);

  final HelloModel _self;
  final $Res Function(HelloModel) _then;

/// Create a copy of HelloModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phoneId = null,Object? nonce = null,Object? visible = null,Object? name = freezed,}) {
  return _then(_self.copyWith(
phoneId: null == phoneId ? _self.phoneId : phoneId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HelloModel].
extension HelloModelPatterns on HelloModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelloModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelloModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelloModel value)  $default,){
final _that = this;
switch (_that) {
case _HelloModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelloModel value)?  $default,){
final _that = this;
switch (_that) {
case _HelloModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phoneId,  String nonce,  bool visible,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelloModel() when $default != null:
return $default(_that.phoneId,_that.nonce,_that.visible,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phoneId,  String nonce,  bool visible,  String? name)  $default,) {final _that = this;
switch (_that) {
case _HelloModel():
return $default(_that.phoneId,_that.nonce,_that.visible,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phoneId,  String nonce,  bool visible,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _HelloModel() when $default != null:
return $default(_that.phoneId,_that.nonce,_that.visible,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HelloModel implements HelloModel {
  const _HelloModel({required this.phoneId, required this.nonce, required this.visible, this.name});
  factory _HelloModel.fromJson(Map<String, dynamic> json) => _$HelloModelFromJson(json);

@override final  String phoneId;
@override final  String nonce;
@override final  bool visible;
@override final  String? name;

/// Create a copy of HelloModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelloModelCopyWith<_HelloModel> get copyWith => __$HelloModelCopyWithImpl<_HelloModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HelloModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelloModel&&(identical(other.phoneId, phoneId) || other.phoneId == phoneId)&&(identical(other.nonce, nonce) || other.nonce == nonce)&&(identical(other.visible, visible) || other.visible == visible)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,phoneId,nonce,visible,name);

@override
String toString() {
  return 'HelloModel(phoneId: $phoneId, nonce: $nonce, visible: $visible, name: $name)';
}


}

/// @nodoc
abstract mixin class _$HelloModelCopyWith<$Res> implements $HelloModelCopyWith<$Res> {
  factory _$HelloModelCopyWith(_HelloModel value, $Res Function(_HelloModel) _then) = __$HelloModelCopyWithImpl;
@override @useResult
$Res call({
 String phoneId, String nonce, bool visible, String? name
});




}
/// @nodoc
class __$HelloModelCopyWithImpl<$Res>
    implements _$HelloModelCopyWith<$Res> {
  __$HelloModelCopyWithImpl(this._self, this._then);

  final _HelloModel _self;
  final $Res Function(_HelloModel) _then;

/// Create a copy of HelloModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phoneId = null,Object? nonce = null,Object? visible = null,Object? name = freezed,}) {
  return _then(_HelloModel(
phoneId: null == phoneId ? _self.phoneId : phoneId // ignore: cast_nullable_to_non_nullable
as String,nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AuthModel {

 String get pcId; String get signature;
/// Create a copy of AuthModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthModelCopyWith<AuthModel> get copyWith => _$AuthModelCopyWithImpl<AuthModel>(this as AuthModel, _$identity);

  /// Serializes this AuthModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthModel&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.signature, signature) || other.signature == signature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pcId,signature);

@override
String toString() {
  return 'AuthModel(pcId: $pcId, signature: $signature)';
}


}

/// @nodoc
abstract mixin class $AuthModelCopyWith<$Res>  {
  factory $AuthModelCopyWith(AuthModel value, $Res Function(AuthModel) _then) = _$AuthModelCopyWithImpl;
@useResult
$Res call({
 String pcId, String signature
});




}
/// @nodoc
class _$AuthModelCopyWithImpl<$Res>
    implements $AuthModelCopyWith<$Res> {
  _$AuthModelCopyWithImpl(this._self, this._then);

  final AuthModel _self;
  final $Res Function(AuthModel) _then;

/// Create a copy of AuthModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pcId = null,Object? signature = null,}) {
  return _then(_self.copyWith(
pcId: null == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String,signature: null == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthModel].
extension AuthModelPatterns on AuthModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthModel value)  $default,){
final _that = this;
switch (_that) {
case _AuthModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthModel value)?  $default,){
final _that = this;
switch (_that) {
case _AuthModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String pcId,  String signature)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthModel() when $default != null:
return $default(_that.pcId,_that.signature);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String pcId,  String signature)  $default,) {final _that = this;
switch (_that) {
case _AuthModel():
return $default(_that.pcId,_that.signature);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String pcId,  String signature)?  $default,) {final _that = this;
switch (_that) {
case _AuthModel() when $default != null:
return $default(_that.pcId,_that.signature);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuthModel implements AuthModel {
  const _AuthModel({required this.pcId, required this.signature});
  factory _AuthModel.fromJson(Map<String, dynamic> json) => _$AuthModelFromJson(json);

@override final  String pcId;
@override final  String signature;

/// Create a copy of AuthModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthModelCopyWith<_AuthModel> get copyWith => __$AuthModelCopyWithImpl<_AuthModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuthModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthModel&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.signature, signature) || other.signature == signature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pcId,signature);

@override
String toString() {
  return 'AuthModel(pcId: $pcId, signature: $signature)';
}


}

/// @nodoc
abstract mixin class _$AuthModelCopyWith<$Res> implements $AuthModelCopyWith<$Res> {
  factory _$AuthModelCopyWith(_AuthModel value, $Res Function(_AuthModel) _then) = __$AuthModelCopyWithImpl;
@override @useResult
$Res call({
 String pcId, String signature
});




}
/// @nodoc
class __$AuthModelCopyWithImpl<$Res>
    implements _$AuthModelCopyWith<$Res> {
  __$AuthModelCopyWithImpl(this._self, this._then);

  final _AuthModel _self;
  final $Res Function(_AuthModel) _then;

/// Create a copy of AuthModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pcId = null,Object? signature = null,}) {
  return _then(_AuthModel(
pcId: null == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String,signature: null == signature ? _self.signature : signature // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PairRequestModel {

 String get pcId; String get name; String get publicKey; String get commitment;
/// Create a copy of PairRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairRequestModelCopyWith<PairRequestModel> get copyWith => _$PairRequestModelCopyWithImpl<PairRequestModel>(this as PairRequestModel, _$identity);

  /// Serializes this PairRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PairRequestModel&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.name, name) || other.name == name)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey)&&(identical(other.commitment, commitment) || other.commitment == commitment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pcId,name,publicKey,commitment);

@override
String toString() {
  return 'PairRequestModel(pcId: $pcId, name: $name, publicKey: $publicKey, commitment: $commitment)';
}


}

/// @nodoc
abstract mixin class $PairRequestModelCopyWith<$Res>  {
  factory $PairRequestModelCopyWith(PairRequestModel value, $Res Function(PairRequestModel) _then) = _$PairRequestModelCopyWithImpl;
@useResult
$Res call({
 String pcId, String name, String publicKey, String commitment
});




}
/// @nodoc
class _$PairRequestModelCopyWithImpl<$Res>
    implements $PairRequestModelCopyWith<$Res> {
  _$PairRequestModelCopyWithImpl(this._self, this._then);

  final PairRequestModel _self;
  final $Res Function(PairRequestModel) _then;

/// Create a copy of PairRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pcId = null,Object? name = null,Object? publicKey = null,Object? commitment = null,}) {
  return _then(_self.copyWith(
pcId: null == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PairRequestModel].
extension PairRequestModelPatterns on PairRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PairRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PairRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PairRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _PairRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PairRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _PairRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String pcId,  String name,  String publicKey,  String commitment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PairRequestModel() when $default != null:
return $default(_that.pcId,_that.name,_that.publicKey,_that.commitment);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String pcId,  String name,  String publicKey,  String commitment)  $default,) {final _that = this;
switch (_that) {
case _PairRequestModel():
return $default(_that.pcId,_that.name,_that.publicKey,_that.commitment);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String pcId,  String name,  String publicKey,  String commitment)?  $default,) {final _that = this;
switch (_that) {
case _PairRequestModel() when $default != null:
return $default(_that.pcId,_that.name,_that.publicKey,_that.commitment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PairRequestModel implements PairRequestModel {
  const _PairRequestModel({required this.pcId, required this.name, required this.publicKey, required this.commitment});
  factory _PairRequestModel.fromJson(Map<String, dynamic> json) => _$PairRequestModelFromJson(json);

@override final  String pcId;
@override final  String name;
@override final  String publicKey;
@override final  String commitment;

/// Create a copy of PairRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PairRequestModelCopyWith<_PairRequestModel> get copyWith => __$PairRequestModelCopyWithImpl<_PairRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PairRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PairRequestModel&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.name, name) || other.name == name)&&(identical(other.publicKey, publicKey) || other.publicKey == publicKey)&&(identical(other.commitment, commitment) || other.commitment == commitment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pcId,name,publicKey,commitment);

@override
String toString() {
  return 'PairRequestModel(pcId: $pcId, name: $name, publicKey: $publicKey, commitment: $commitment)';
}


}

/// @nodoc
abstract mixin class _$PairRequestModelCopyWith<$Res> implements $PairRequestModelCopyWith<$Res> {
  factory _$PairRequestModelCopyWith(_PairRequestModel value, $Res Function(_PairRequestModel) _then) = __$PairRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String pcId, String name, String publicKey, String commitment
});




}
/// @nodoc
class __$PairRequestModelCopyWithImpl<$Res>
    implements _$PairRequestModelCopyWith<$Res> {
  __$PairRequestModelCopyWithImpl(this._self, this._then);

  final _PairRequestModel _self;
  final $Res Function(_PairRequestModel) _then;

/// Create a copy of PairRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pcId = null,Object? name = null,Object? publicKey = null,Object? commitment = null,}) {
  return _then(_PairRequestModel(
pcId: null == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,publicKey: null == publicKey ? _self.publicKey : publicKey // ignore: cast_nullable_to_non_nullable
as String,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NonceModel {

 String get nonce;
/// Create a copy of NonceModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NonceModelCopyWith<NonceModel> get copyWith => _$NonceModelCopyWithImpl<NonceModel>(this as NonceModel, _$identity);

  /// Serializes this NonceModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NonceModel&&(identical(other.nonce, nonce) || other.nonce == nonce));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nonce);

@override
String toString() {
  return 'NonceModel(nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class $NonceModelCopyWith<$Res>  {
  factory $NonceModelCopyWith(NonceModel value, $Res Function(NonceModel) _then) = _$NonceModelCopyWithImpl;
@useResult
$Res call({
 String nonce
});




}
/// @nodoc
class _$NonceModelCopyWithImpl<$Res>
    implements $NonceModelCopyWith<$Res> {
  _$NonceModelCopyWithImpl(this._self, this._then);

  final NonceModel _self;
  final $Res Function(NonceModel) _then;

/// Create a copy of NonceModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nonce = null,}) {
  return _then(_self.copyWith(
nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NonceModel].
extension NonceModelPatterns on NonceModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NonceModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NonceModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NonceModel value)  $default,){
final _that = this;
switch (_that) {
case _NonceModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NonceModel value)?  $default,){
final _that = this;
switch (_that) {
case _NonceModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nonce)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NonceModel() when $default != null:
return $default(_that.nonce);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nonce)  $default,) {final _that = this;
switch (_that) {
case _NonceModel():
return $default(_that.nonce);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nonce)?  $default,) {final _that = this;
switch (_that) {
case _NonceModel() when $default != null:
return $default(_that.nonce);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NonceModel implements NonceModel {
  const _NonceModel({required this.nonce});
  factory _NonceModel.fromJson(Map<String, dynamic> json) => _$NonceModelFromJson(json);

@override final  String nonce;

/// Create a copy of NonceModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NonceModelCopyWith<_NonceModel> get copyWith => __$NonceModelCopyWithImpl<_NonceModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NonceModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NonceModel&&(identical(other.nonce, nonce) || other.nonce == nonce));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,nonce);

@override
String toString() {
  return 'NonceModel(nonce: $nonce)';
}


}

/// @nodoc
abstract mixin class _$NonceModelCopyWith<$Res> implements $NonceModelCopyWith<$Res> {
  factory _$NonceModelCopyWith(_NonceModel value, $Res Function(_NonceModel) _then) = __$NonceModelCopyWithImpl;
@override @useResult
$Res call({
 String nonce
});




}
/// @nodoc
class __$NonceModelCopyWithImpl<$Res>
    implements _$NonceModelCopyWith<$Res> {
  __$NonceModelCopyWithImpl(this._self, this._then);

  final _NonceModel _self;
  final $Res Function(_NonceModel) _then;

/// Create a copy of NonceModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nonce = null,}) {
  return _then(_NonceModel(
nonce: null == nonce ? _self.nonce : nonce // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AcceptedModel {

 String get name;
/// Create a copy of AcceptedModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AcceptedModelCopyWith<AcceptedModel> get copyWith => _$AcceptedModelCopyWithImpl<AcceptedModel>(this as AcceptedModel, _$identity);

  /// Serializes this AcceptedModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AcceptedModel&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'AcceptedModel(name: $name)';
}


}

/// @nodoc
abstract mixin class $AcceptedModelCopyWith<$Res>  {
  factory $AcceptedModelCopyWith(AcceptedModel value, $Res Function(AcceptedModel) _then) = _$AcceptedModelCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class _$AcceptedModelCopyWithImpl<$Res>
    implements $AcceptedModelCopyWith<$Res> {
  _$AcceptedModelCopyWithImpl(this._self, this._then);

  final AcceptedModel _self;
  final $Res Function(AcceptedModel) _then;

/// Create a copy of AcceptedModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AcceptedModel].
extension AcceptedModelPatterns on AcceptedModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AcceptedModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AcceptedModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AcceptedModel value)  $default,){
final _that = this;
switch (_that) {
case _AcceptedModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AcceptedModel value)?  $default,){
final _that = this;
switch (_that) {
case _AcceptedModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AcceptedModel() when $default != null:
return $default(_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name)  $default,) {final _that = this;
switch (_that) {
case _AcceptedModel():
return $default(_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name)?  $default,) {final _that = this;
switch (_that) {
case _AcceptedModel() when $default != null:
return $default(_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AcceptedModel implements AcceptedModel {
  const _AcceptedModel({required this.name});
  factory _AcceptedModel.fromJson(Map<String, dynamic> json) => _$AcceptedModelFromJson(json);

@override final  String name;

/// Create a copy of AcceptedModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptedModelCopyWith<_AcceptedModel> get copyWith => __$AcceptedModelCopyWithImpl<_AcceptedModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AcceptedModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AcceptedModel&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'AcceptedModel(name: $name)';
}


}

/// @nodoc
abstract mixin class _$AcceptedModelCopyWith<$Res> implements $AcceptedModelCopyWith<$Res> {
  factory _$AcceptedModelCopyWith(_AcceptedModel value, $Res Function(_AcceptedModel) _then) = __$AcceptedModelCopyWithImpl;
@override @useResult
$Res call({
 String name
});




}
/// @nodoc
class __$AcceptedModelCopyWithImpl<$Res>
    implements _$AcceptedModelCopyWith<$Res> {
  __$AcceptedModelCopyWithImpl(this._self, this._then);

  final _AcceptedModel _self;
  final $Res Function(_AcceptedModel) _then;

/// Create a copy of AcceptedModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_AcceptedModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RefusedModel {

@JsonKey(unknownEnumValue: RefusalReason.unknown) RefusalReason get reason;
/// Create a copy of RefusedModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefusedModelCopyWith<RefusedModel> get copyWith => _$RefusedModelCopyWithImpl<RefusedModel>(this as RefusedModel, _$identity);

  /// Serializes this RefusedModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RefusedModel&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'RefusedModel(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $RefusedModelCopyWith<$Res>  {
  factory $RefusedModelCopyWith(RefusedModel value, $Res Function(RefusedModel) _then) = _$RefusedModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: RefusalReason.unknown) RefusalReason reason
});




}
/// @nodoc
class _$RefusedModelCopyWithImpl<$Res>
    implements $RefusedModelCopyWith<$Res> {
  _$RefusedModelCopyWithImpl(this._self, this._then);

  final RefusedModel _self;
  final $Res Function(RefusedModel) _then;

/// Create a copy of RefusedModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,}) {
  return _then(_self.copyWith(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as RefusalReason,
  ));
}

}


/// Adds pattern-matching-related methods to [RefusedModel].
extension RefusedModelPatterns on RefusedModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RefusedModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RefusedModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RefusedModel value)  $default,){
final _that = this;
switch (_that) {
case _RefusedModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RefusedModel value)?  $default,){
final _that = this;
switch (_that) {
case _RefusedModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RefusalReason.unknown)  RefusalReason reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RefusedModel() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: RefusalReason.unknown)  RefusalReason reason)  $default,) {final _that = this;
switch (_that) {
case _RefusedModel():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: RefusalReason.unknown)  RefusalReason reason)?  $default,) {final _that = this;
switch (_that) {
case _RefusedModel() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RefusedModel implements RefusedModel {
  const _RefusedModel({@JsonKey(unknownEnumValue: RefusalReason.unknown) required this.reason});
  factory _RefusedModel.fromJson(Map<String, dynamic> json) => _$RefusedModelFromJson(json);

@override@JsonKey(unknownEnumValue: RefusalReason.unknown) final  RefusalReason reason;

/// Create a copy of RefusedModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RefusedModelCopyWith<_RefusedModel> get copyWith => __$RefusedModelCopyWithImpl<_RefusedModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RefusedModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RefusedModel&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,reason);

@override
String toString() {
  return 'RefusedModel(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$RefusedModelCopyWith<$Res> implements $RefusedModelCopyWith<$Res> {
  factory _$RefusedModelCopyWith(_RefusedModel value, $Res Function(_RefusedModel) _then) = __$RefusedModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: RefusalReason.unknown) RefusalReason reason
});




}
/// @nodoc
class __$RefusedModelCopyWithImpl<$Res>
    implements _$RefusedModelCopyWith<$Res> {
  __$RefusedModelCopyWithImpl(this._self, this._then);

  final _RefusedModel _self;
  final $Res Function(_RefusedModel) _then;

/// Create a copy of RefusedModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_RefusedModel(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as RefusalReason,
  ));
}


}

// dart format on
