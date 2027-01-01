// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'volume_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VolumeModel {

 VolumeChannelModel get master;/// Null when the PC has no microphone.
 VolumeChannelModel? get microphone; List<VolumeChannelModel> get apps;
/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeModelCopyWith<VolumeModel> get copyWith => _$VolumeModelCopyWithImpl<VolumeModel>(this as VolumeModel, _$identity);

  /// Serializes this VolumeModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeModel&&(identical(other.master, master) || other.master == master)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&const DeepCollectionEquality().equals(other.apps, apps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,master,microphone,const DeepCollectionEquality().hash(apps));

@override
String toString() {
  return 'VolumeModel(master: $master, microphone: $microphone, apps: $apps)';
}


}

/// @nodoc
abstract mixin class $VolumeModelCopyWith<$Res>  {
  factory $VolumeModelCopyWith(VolumeModel value, $Res Function(VolumeModel) _then) = _$VolumeModelCopyWithImpl;
@useResult
$Res call({
 VolumeChannelModel master, VolumeChannelModel? microphone, List<VolumeChannelModel> apps
});


$VolumeChannelModelCopyWith<$Res> get master;$VolumeChannelModelCopyWith<$Res>? get microphone;

}
/// @nodoc
class _$VolumeModelCopyWithImpl<$Res>
    implements $VolumeModelCopyWith<$Res> {
  _$VolumeModelCopyWithImpl(this._self, this._then);

  final VolumeModel _self;
  final $Res Function(VolumeModel) _then;

/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? master = null,Object? microphone = freezed,Object? apps = null,}) {
  return _then(_self.copyWith(
master: null == master ? _self.master : master // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel?,apps: null == apps ? _self.apps : apps // ignore: cast_nullable_to_non_nullable
as List<VolumeChannelModel>,
  ));
}
/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res> get master {
  
  return $VolumeChannelModelCopyWith<$Res>(_self.master, (value) {
    return _then(_self.copyWith(master: value));
  });
}/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res>? get microphone {
    if (_self.microphone == null) {
    return null;
  }

  return $VolumeChannelModelCopyWith<$Res>(_self.microphone!, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}
}


/// Adds pattern-matching-related methods to [VolumeModel].
extension VolumeModelPatterns on VolumeModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VolumeModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VolumeModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VolumeModel value)  $default,){
final _that = this;
switch (_that) {
case _VolumeModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VolumeModel value)?  $default,){
final _that = this;
switch (_that) {
case _VolumeModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VolumeChannelModel master,  VolumeChannelModel? microphone,  List<VolumeChannelModel> apps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VolumeModel() when $default != null:
return $default(_that.master,_that.microphone,_that.apps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VolumeChannelModel master,  VolumeChannelModel? microphone,  List<VolumeChannelModel> apps)  $default,) {final _that = this;
switch (_that) {
case _VolumeModel():
return $default(_that.master,_that.microphone,_that.apps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VolumeChannelModel master,  VolumeChannelModel? microphone,  List<VolumeChannelModel> apps)?  $default,) {final _that = this;
switch (_that) {
case _VolumeModel() when $default != null:
return $default(_that.master,_that.microphone,_that.apps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VolumeModel implements VolumeModel {
  const _VolumeModel({required this.master, this.microphone, final  List<VolumeChannelModel> apps = const <VolumeChannelModel>[]}): _apps = apps;
  factory _VolumeModel.fromJson(Map<String, dynamic> json) => _$VolumeModelFromJson(json);

@override final  VolumeChannelModel master;
/// Null when the PC has no microphone.
@override final  VolumeChannelModel? microphone;
 final  List<VolumeChannelModel> _apps;
@override@JsonKey() List<VolumeChannelModel> get apps {
  if (_apps is EqualUnmodifiableListView) return _apps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apps);
}


/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VolumeModelCopyWith<_VolumeModel> get copyWith => __$VolumeModelCopyWithImpl<_VolumeModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VolumeModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VolumeModel&&(identical(other.master, master) || other.master == master)&&(identical(other.microphone, microphone) || other.microphone == microphone)&&const DeepCollectionEquality().equals(other._apps, _apps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,master,microphone,const DeepCollectionEquality().hash(_apps));

@override
String toString() {
  return 'VolumeModel(master: $master, microphone: $microphone, apps: $apps)';
}


}

/// @nodoc
abstract mixin class _$VolumeModelCopyWith<$Res> implements $VolumeModelCopyWith<$Res> {
  factory _$VolumeModelCopyWith(_VolumeModel value, $Res Function(_VolumeModel) _then) = __$VolumeModelCopyWithImpl;
@override @useResult
$Res call({
 VolumeChannelModel master, VolumeChannelModel? microphone, List<VolumeChannelModel> apps
});


@override $VolumeChannelModelCopyWith<$Res> get master;@override $VolumeChannelModelCopyWith<$Res>? get microphone;

}
/// @nodoc
class __$VolumeModelCopyWithImpl<$Res>
    implements _$VolumeModelCopyWith<$Res> {
  __$VolumeModelCopyWithImpl(this._self, this._then);

  final _VolumeModel _self;
  final $Res Function(_VolumeModel) _then;

/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? master = null,Object? microphone = freezed,Object? apps = null,}) {
  return _then(_VolumeModel(
master: null == master ? _self.master : master // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel,microphone: freezed == microphone ? _self.microphone : microphone // ignore: cast_nullable_to_non_nullable
as VolumeChannelModel?,apps: null == apps ? _self._apps : apps // ignore: cast_nullable_to_non_nullable
as List<VolumeChannelModel>,
  ));
}

/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res> get master {
  
  return $VolumeChannelModelCopyWith<$Res>(_self.master, (value) {
    return _then(_self.copyWith(master: value));
  });
}/// Create a copy of VolumeModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<$Res>? get microphone {
    if (_self.microphone == null) {
    return null;
  }

  return $VolumeChannelModelCopyWith<$Res>(_self.microphone!, (value) {
    return _then(_self.copyWith(microphone: value));
  });
}
}


/// @nodoc
mixin _$VolumeChannelModel {

 int get id;/// Empty for the whole PC and the microphone.
 String get name;/// From 0 to 100.
 int get level; bool get muted;
/// Create a copy of VolumeChannelModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeChannelModelCopyWith<VolumeChannelModel> get copyWith => _$VolumeChannelModelCopyWithImpl<VolumeChannelModel>(this as VolumeChannelModel, _$identity);

  /// Serializes this VolumeChannelModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeChannelModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.level, level) || other.level == level)&&(identical(other.muted, muted) || other.muted == muted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,level,muted);

@override
String toString() {
  return 'VolumeChannelModel(id: $id, name: $name, level: $level, muted: $muted)';
}


}

/// @nodoc
abstract mixin class $VolumeChannelModelCopyWith<$Res>  {
  factory $VolumeChannelModelCopyWith(VolumeChannelModel value, $Res Function(VolumeChannelModel) _then) = _$VolumeChannelModelCopyWithImpl;
@useResult
$Res call({
 int id, String name, int level, bool muted
});




}
/// @nodoc
class _$VolumeChannelModelCopyWithImpl<$Res>
    implements $VolumeChannelModelCopyWith<$Res> {
  _$VolumeChannelModelCopyWithImpl(this._self, this._then);

  final VolumeChannelModel _self;
  final $Res Function(VolumeChannelModel) _then;

/// Create a copy of VolumeChannelModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? level = null,Object? muted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VolumeChannelModel].
extension VolumeChannelModelPatterns on VolumeChannelModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VolumeChannelModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VolumeChannelModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VolumeChannelModel value)  $default,){
final _that = this;
switch (_that) {
case _VolumeChannelModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VolumeChannelModel value)?  $default,){
final _that = this;
switch (_that) {
case _VolumeChannelModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int level,  bool muted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VolumeChannelModel() when $default != null:
return $default(_that.id,_that.name,_that.level,_that.muted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int level,  bool muted)  $default,) {final _that = this;
switch (_that) {
case _VolumeChannelModel():
return $default(_that.id,_that.name,_that.level,_that.muted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int level,  bool muted)?  $default,) {final _that = this;
switch (_that) {
case _VolumeChannelModel() when $default != null:
return $default(_that.id,_that.name,_that.level,_that.muted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VolumeChannelModel implements VolumeChannelModel {
  const _VolumeChannelModel({required this.id, required this.name, required this.level, required this.muted});
  factory _VolumeChannelModel.fromJson(Map<String, dynamic> json) => _$VolumeChannelModelFromJson(json);

@override final  int id;
/// Empty for the whole PC and the microphone.
@override final  String name;
/// From 0 to 100.
@override final  int level;
@override final  bool muted;

/// Create a copy of VolumeChannelModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VolumeChannelModelCopyWith<_VolumeChannelModel> get copyWith => __$VolumeChannelModelCopyWithImpl<_VolumeChannelModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VolumeChannelModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VolumeChannelModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.level, level) || other.level == level)&&(identical(other.muted, muted) || other.muted == muted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,level,muted);

@override
String toString() {
  return 'VolumeChannelModel(id: $id, name: $name, level: $level, muted: $muted)';
}


}

/// @nodoc
abstract mixin class _$VolumeChannelModelCopyWith<$Res> implements $VolumeChannelModelCopyWith<$Res> {
  factory _$VolumeChannelModelCopyWith(_VolumeChannelModel value, $Res Function(_VolumeChannelModel) _then) = __$VolumeChannelModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int level, bool muted
});




}
/// @nodoc
class __$VolumeChannelModelCopyWithImpl<$Res>
    implements _$VolumeChannelModelCopyWith<$Res> {
  __$VolumeChannelModelCopyWithImpl(this._self, this._then);

  final _VolumeChannelModel _self;
  final $Res Function(_VolumeChannelModel) _then;

/// Create a copy of VolumeChannelModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? level = null,Object? muted = null,}) {
  return _then(_VolumeChannelModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,muted: null == muted ? _self.muted : muted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
