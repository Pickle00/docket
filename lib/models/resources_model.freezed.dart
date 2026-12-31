// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resources_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResourcesModel {

 CpuModel get cpu; MemoryModel get memory; DiskModel get disk; NetworkModel get network; GpuModel? get gpu;
/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResourcesModelCopyWith<ResourcesModel> get copyWith => _$ResourcesModelCopyWithImpl<ResourcesModel>(this as ResourcesModel, _$identity);

  /// Serializes this ResourcesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResourcesModel&&(identical(other.cpu, cpu) || other.cpu == cpu)&&(identical(other.memory, memory) || other.memory == memory)&&(identical(other.disk, disk) || other.disk == disk)&&(identical(other.network, network) || other.network == network)&&(identical(other.gpu, gpu) || other.gpu == gpu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cpu,memory,disk,network,gpu);

@override
String toString() {
  return 'ResourcesModel(cpu: $cpu, memory: $memory, disk: $disk, network: $network, gpu: $gpu)';
}


}

/// @nodoc
abstract mixin class $ResourcesModelCopyWith<$Res>  {
  factory $ResourcesModelCopyWith(ResourcesModel value, $Res Function(ResourcesModel) _then) = _$ResourcesModelCopyWithImpl;
@useResult
$Res call({
 CpuModel cpu, MemoryModel memory, DiskModel disk, NetworkModel network, GpuModel? gpu
});


$CpuModelCopyWith<$Res> get cpu;$MemoryModelCopyWith<$Res> get memory;$DiskModelCopyWith<$Res> get disk;$NetworkModelCopyWith<$Res> get network;$GpuModelCopyWith<$Res>? get gpu;

}
/// @nodoc
class _$ResourcesModelCopyWithImpl<$Res>
    implements $ResourcesModelCopyWith<$Res> {
  _$ResourcesModelCopyWithImpl(this._self, this._then);

  final ResourcesModel _self;
  final $Res Function(ResourcesModel) _then;

/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cpu = null,Object? memory = null,Object? disk = null,Object? network = null,Object? gpu = freezed,}) {
  return _then(_self.copyWith(
cpu: null == cpu ? _self.cpu : cpu // ignore: cast_nullable_to_non_nullable
as CpuModel,memory: null == memory ? _self.memory : memory // ignore: cast_nullable_to_non_nullable
as MemoryModel,disk: null == disk ? _self.disk : disk // ignore: cast_nullable_to_non_nullable
as DiskModel,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkModel,gpu: freezed == gpu ? _self.gpu : gpu // ignore: cast_nullable_to_non_nullable
as GpuModel?,
  ));
}
/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CpuModelCopyWith<$Res> get cpu {
  
  return $CpuModelCopyWith<$Res>(_self.cpu, (value) {
    return _then(_self.copyWith(cpu: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemoryModelCopyWith<$Res> get memory {
  
  return $MemoryModelCopyWith<$Res>(_self.memory, (value) {
    return _then(_self.copyWith(memory: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiskModelCopyWith<$Res> get disk {
  
  return $DiskModelCopyWith<$Res>(_self.disk, (value) {
    return _then(_self.copyWith(disk: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkModelCopyWith<$Res> get network {
  
  return $NetworkModelCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GpuModelCopyWith<$Res>? get gpu {
    if (_self.gpu == null) {
    return null;
  }

  return $GpuModelCopyWith<$Res>(_self.gpu!, (value) {
    return _then(_self.copyWith(gpu: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResourcesModel].
extension ResourcesModelPatterns on ResourcesModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResourcesModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResourcesModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResourcesModel value)  $default,){
final _that = this;
switch (_that) {
case _ResourcesModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResourcesModel value)?  $default,){
final _that = this;
switch (_that) {
case _ResourcesModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CpuModel cpu,  MemoryModel memory,  DiskModel disk,  NetworkModel network,  GpuModel? gpu)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResourcesModel() when $default != null:
return $default(_that.cpu,_that.memory,_that.disk,_that.network,_that.gpu);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CpuModel cpu,  MemoryModel memory,  DiskModel disk,  NetworkModel network,  GpuModel? gpu)  $default,) {final _that = this;
switch (_that) {
case _ResourcesModel():
return $default(_that.cpu,_that.memory,_that.disk,_that.network,_that.gpu);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CpuModel cpu,  MemoryModel memory,  DiskModel disk,  NetworkModel network,  GpuModel? gpu)?  $default,) {final _that = this;
switch (_that) {
case _ResourcesModel() when $default != null:
return $default(_that.cpu,_that.memory,_that.disk,_that.network,_that.gpu);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResourcesModel implements ResourcesModel {
  const _ResourcesModel({required this.cpu, required this.memory, required this.disk, required this.network, this.gpu});
  factory _ResourcesModel.fromJson(Map<String, dynamic> json) => _$ResourcesModelFromJson(json);

@override final  CpuModel cpu;
@override final  MemoryModel memory;
@override final  DiskModel disk;
@override final  NetworkModel network;
@override final  GpuModel? gpu;

/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResourcesModelCopyWith<_ResourcesModel> get copyWith => __$ResourcesModelCopyWithImpl<_ResourcesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResourcesModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResourcesModel&&(identical(other.cpu, cpu) || other.cpu == cpu)&&(identical(other.memory, memory) || other.memory == memory)&&(identical(other.disk, disk) || other.disk == disk)&&(identical(other.network, network) || other.network == network)&&(identical(other.gpu, gpu) || other.gpu == gpu));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cpu,memory,disk,network,gpu);

@override
String toString() {
  return 'ResourcesModel(cpu: $cpu, memory: $memory, disk: $disk, network: $network, gpu: $gpu)';
}


}

/// @nodoc
abstract mixin class _$ResourcesModelCopyWith<$Res> implements $ResourcesModelCopyWith<$Res> {
  factory _$ResourcesModelCopyWith(_ResourcesModel value, $Res Function(_ResourcesModel) _then) = __$ResourcesModelCopyWithImpl;
@override @useResult
$Res call({
 CpuModel cpu, MemoryModel memory, DiskModel disk, NetworkModel network, GpuModel? gpu
});


@override $CpuModelCopyWith<$Res> get cpu;@override $MemoryModelCopyWith<$Res> get memory;@override $DiskModelCopyWith<$Res> get disk;@override $NetworkModelCopyWith<$Res> get network;@override $GpuModelCopyWith<$Res>? get gpu;

}
/// @nodoc
class __$ResourcesModelCopyWithImpl<$Res>
    implements _$ResourcesModelCopyWith<$Res> {
  __$ResourcesModelCopyWithImpl(this._self, this._then);

  final _ResourcesModel _self;
  final $Res Function(_ResourcesModel) _then;

/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cpu = null,Object? memory = null,Object? disk = null,Object? network = null,Object? gpu = freezed,}) {
  return _then(_ResourcesModel(
cpu: null == cpu ? _self.cpu : cpu // ignore: cast_nullable_to_non_nullable
as CpuModel,memory: null == memory ? _self.memory : memory // ignore: cast_nullable_to_non_nullable
as MemoryModel,disk: null == disk ? _self.disk : disk // ignore: cast_nullable_to_non_nullable
as DiskModel,network: null == network ? _self.network : network // ignore: cast_nullable_to_non_nullable
as NetworkModel,gpu: freezed == gpu ? _self.gpu : gpu // ignore: cast_nullable_to_non_nullable
as GpuModel?,
  ));
}

/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CpuModelCopyWith<$Res> get cpu {
  
  return $CpuModelCopyWith<$Res>(_self.cpu, (value) {
    return _then(_self.copyWith(cpu: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemoryModelCopyWith<$Res> get memory {
  
  return $MemoryModelCopyWith<$Res>(_self.memory, (value) {
    return _then(_self.copyWith(memory: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiskModelCopyWith<$Res> get disk {
  
  return $DiskModelCopyWith<$Res>(_self.disk, (value) {
    return _then(_self.copyWith(disk: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NetworkModelCopyWith<$Res> get network {
  
  return $NetworkModelCopyWith<$Res>(_self.network, (value) {
    return _then(_self.copyWith(network: value));
  });
}/// Create a copy of ResourcesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GpuModelCopyWith<$Res>? get gpu {
    if (_self.gpu == null) {
    return null;
  }

  return $GpuModelCopyWith<$Res>(_self.gpu!, (value) {
    return _then(_self.copyWith(gpu: value));
  });
}
}


/// @nodoc
mixin _$CpuModel {

 double get load; double? get busiestCore; double? get tempC; double? get clockGhz; double? get powerW;
/// Create a copy of CpuModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CpuModelCopyWith<CpuModel> get copyWith => _$CpuModelCopyWithImpl<CpuModel>(this as CpuModel, _$identity);

  /// Serializes this CpuModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CpuModel&&(identical(other.load, load) || other.load == load)&&(identical(other.busiestCore, busiestCore) || other.busiestCore == busiestCore)&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.clockGhz, clockGhz) || other.clockGhz == clockGhz)&&(identical(other.powerW, powerW) || other.powerW == powerW));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,load,busiestCore,tempC,clockGhz,powerW);

@override
String toString() {
  return 'CpuModel(load: $load, busiestCore: $busiestCore, tempC: $tempC, clockGhz: $clockGhz, powerW: $powerW)';
}


}

/// @nodoc
abstract mixin class $CpuModelCopyWith<$Res>  {
  factory $CpuModelCopyWith(CpuModel value, $Res Function(CpuModel) _then) = _$CpuModelCopyWithImpl;
@useResult
$Res call({
 double load, double? busiestCore, double? tempC, double? clockGhz, double? powerW
});




}
/// @nodoc
class _$CpuModelCopyWithImpl<$Res>
    implements $CpuModelCopyWith<$Res> {
  _$CpuModelCopyWithImpl(this._self, this._then);

  final CpuModel _self;
  final $Res Function(CpuModel) _then;

/// Create a copy of CpuModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? load = null,Object? busiestCore = freezed,Object? tempC = freezed,Object? clockGhz = freezed,Object? powerW = freezed,}) {
  return _then(_self.copyWith(
load: null == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double,busiestCore: freezed == busiestCore ? _self.busiestCore : busiestCore // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,clockGhz: freezed == clockGhz ? _self.clockGhz : clockGhz // ignore: cast_nullable_to_non_nullable
as double?,powerW: freezed == powerW ? _self.powerW : powerW // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [CpuModel].
extension CpuModelPatterns on CpuModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CpuModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CpuModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CpuModel value)  $default,){
final _that = this;
switch (_that) {
case _CpuModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CpuModel value)?  $default,){
final _that = this;
switch (_that) {
case _CpuModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double load,  double? busiestCore,  double? tempC,  double? clockGhz,  double? powerW)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CpuModel() when $default != null:
return $default(_that.load,_that.busiestCore,_that.tempC,_that.clockGhz,_that.powerW);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double load,  double? busiestCore,  double? tempC,  double? clockGhz,  double? powerW)  $default,) {final _that = this;
switch (_that) {
case _CpuModel():
return $default(_that.load,_that.busiestCore,_that.tempC,_that.clockGhz,_that.powerW);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double load,  double? busiestCore,  double? tempC,  double? clockGhz,  double? powerW)?  $default,) {final _that = this;
switch (_that) {
case _CpuModel() when $default != null:
return $default(_that.load,_that.busiestCore,_that.tempC,_that.clockGhz,_that.powerW);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CpuModel implements CpuModel {
  const _CpuModel({required this.load, this.busiestCore, this.tempC, this.clockGhz, this.powerW});
  factory _CpuModel.fromJson(Map<String, dynamic> json) => _$CpuModelFromJson(json);

@override final  double load;
@override final  double? busiestCore;
@override final  double? tempC;
@override final  double? clockGhz;
@override final  double? powerW;

/// Create a copy of CpuModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CpuModelCopyWith<_CpuModel> get copyWith => __$CpuModelCopyWithImpl<_CpuModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CpuModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CpuModel&&(identical(other.load, load) || other.load == load)&&(identical(other.busiestCore, busiestCore) || other.busiestCore == busiestCore)&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.clockGhz, clockGhz) || other.clockGhz == clockGhz)&&(identical(other.powerW, powerW) || other.powerW == powerW));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,load,busiestCore,tempC,clockGhz,powerW);

@override
String toString() {
  return 'CpuModel(load: $load, busiestCore: $busiestCore, tempC: $tempC, clockGhz: $clockGhz, powerW: $powerW)';
}


}

/// @nodoc
abstract mixin class _$CpuModelCopyWith<$Res> implements $CpuModelCopyWith<$Res> {
  factory _$CpuModelCopyWith(_CpuModel value, $Res Function(_CpuModel) _then) = __$CpuModelCopyWithImpl;
@override @useResult
$Res call({
 double load, double? busiestCore, double? tempC, double? clockGhz, double? powerW
});




}
/// @nodoc
class __$CpuModelCopyWithImpl<$Res>
    implements _$CpuModelCopyWith<$Res> {
  __$CpuModelCopyWithImpl(this._self, this._then);

  final _CpuModel _self;
  final $Res Function(_CpuModel) _then;

/// Create a copy of CpuModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? load = null,Object? busiestCore = freezed,Object? tempC = freezed,Object? clockGhz = freezed,Object? powerW = freezed,}) {
  return _then(_CpuModel(
load: null == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double,busiestCore: freezed == busiestCore ? _self.busiestCore : busiestCore // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,clockGhz: freezed == clockGhz ? _self.clockGhz : clockGhz // ignore: cast_nullable_to_non_nullable
as double?,powerW: freezed == powerW ? _self.powerW : powerW // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$GpuModel {

 double? get load; double? get tempC; double? get clockGhz; double? get powerW; double? get fanRpm; double? get memoryUsedGb; double? get memoryTotalGb;
/// Create a copy of GpuModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GpuModelCopyWith<GpuModel> get copyWith => _$GpuModelCopyWithImpl<GpuModel>(this as GpuModel, _$identity);

  /// Serializes this GpuModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GpuModel&&(identical(other.load, load) || other.load == load)&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.clockGhz, clockGhz) || other.clockGhz == clockGhz)&&(identical(other.powerW, powerW) || other.powerW == powerW)&&(identical(other.fanRpm, fanRpm) || other.fanRpm == fanRpm)&&(identical(other.memoryUsedGb, memoryUsedGb) || other.memoryUsedGb == memoryUsedGb)&&(identical(other.memoryTotalGb, memoryTotalGb) || other.memoryTotalGb == memoryTotalGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,load,tempC,clockGhz,powerW,fanRpm,memoryUsedGb,memoryTotalGb);

@override
String toString() {
  return 'GpuModel(load: $load, tempC: $tempC, clockGhz: $clockGhz, powerW: $powerW, fanRpm: $fanRpm, memoryUsedGb: $memoryUsedGb, memoryTotalGb: $memoryTotalGb)';
}


}

/// @nodoc
abstract mixin class $GpuModelCopyWith<$Res>  {
  factory $GpuModelCopyWith(GpuModel value, $Res Function(GpuModel) _then) = _$GpuModelCopyWithImpl;
@useResult
$Res call({
 double? load, double? tempC, double? clockGhz, double? powerW, double? fanRpm, double? memoryUsedGb, double? memoryTotalGb
});




}
/// @nodoc
class _$GpuModelCopyWithImpl<$Res>
    implements $GpuModelCopyWith<$Res> {
  _$GpuModelCopyWithImpl(this._self, this._then);

  final GpuModel _self;
  final $Res Function(GpuModel) _then;

/// Create a copy of GpuModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? load = freezed,Object? tempC = freezed,Object? clockGhz = freezed,Object? powerW = freezed,Object? fanRpm = freezed,Object? memoryUsedGb = freezed,Object? memoryTotalGb = freezed,}) {
  return _then(_self.copyWith(
load: freezed == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,clockGhz: freezed == clockGhz ? _self.clockGhz : clockGhz // ignore: cast_nullable_to_non_nullable
as double?,powerW: freezed == powerW ? _self.powerW : powerW // ignore: cast_nullable_to_non_nullable
as double?,fanRpm: freezed == fanRpm ? _self.fanRpm : fanRpm // ignore: cast_nullable_to_non_nullable
as double?,memoryUsedGb: freezed == memoryUsedGb ? _self.memoryUsedGb : memoryUsedGb // ignore: cast_nullable_to_non_nullable
as double?,memoryTotalGb: freezed == memoryTotalGb ? _self.memoryTotalGb : memoryTotalGb // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [GpuModel].
extension GpuModelPatterns on GpuModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GpuModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GpuModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GpuModel value)  $default,){
final _that = this;
switch (_that) {
case _GpuModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GpuModel value)?  $default,){
final _that = this;
switch (_that) {
case _GpuModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? load,  double? tempC,  double? clockGhz,  double? powerW,  double? fanRpm,  double? memoryUsedGb,  double? memoryTotalGb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GpuModel() when $default != null:
return $default(_that.load,_that.tempC,_that.clockGhz,_that.powerW,_that.fanRpm,_that.memoryUsedGb,_that.memoryTotalGb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? load,  double? tempC,  double? clockGhz,  double? powerW,  double? fanRpm,  double? memoryUsedGb,  double? memoryTotalGb)  $default,) {final _that = this;
switch (_that) {
case _GpuModel():
return $default(_that.load,_that.tempC,_that.clockGhz,_that.powerW,_that.fanRpm,_that.memoryUsedGb,_that.memoryTotalGb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? load,  double? tempC,  double? clockGhz,  double? powerW,  double? fanRpm,  double? memoryUsedGb,  double? memoryTotalGb)?  $default,) {final _that = this;
switch (_that) {
case _GpuModel() when $default != null:
return $default(_that.load,_that.tempC,_that.clockGhz,_that.powerW,_that.fanRpm,_that.memoryUsedGb,_that.memoryTotalGb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GpuModel implements GpuModel {
  const _GpuModel({this.load, this.tempC, this.clockGhz, this.powerW, this.fanRpm, this.memoryUsedGb, this.memoryTotalGb});
  factory _GpuModel.fromJson(Map<String, dynamic> json) => _$GpuModelFromJson(json);

@override final  double? load;
@override final  double? tempC;
@override final  double? clockGhz;
@override final  double? powerW;
@override final  double? fanRpm;
@override final  double? memoryUsedGb;
@override final  double? memoryTotalGb;

/// Create a copy of GpuModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GpuModelCopyWith<_GpuModel> get copyWith => __$GpuModelCopyWithImpl<_GpuModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GpuModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GpuModel&&(identical(other.load, load) || other.load == load)&&(identical(other.tempC, tempC) || other.tempC == tempC)&&(identical(other.clockGhz, clockGhz) || other.clockGhz == clockGhz)&&(identical(other.powerW, powerW) || other.powerW == powerW)&&(identical(other.fanRpm, fanRpm) || other.fanRpm == fanRpm)&&(identical(other.memoryUsedGb, memoryUsedGb) || other.memoryUsedGb == memoryUsedGb)&&(identical(other.memoryTotalGb, memoryTotalGb) || other.memoryTotalGb == memoryTotalGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,load,tempC,clockGhz,powerW,fanRpm,memoryUsedGb,memoryTotalGb);

@override
String toString() {
  return 'GpuModel(load: $load, tempC: $tempC, clockGhz: $clockGhz, powerW: $powerW, fanRpm: $fanRpm, memoryUsedGb: $memoryUsedGb, memoryTotalGb: $memoryTotalGb)';
}


}

/// @nodoc
abstract mixin class _$GpuModelCopyWith<$Res> implements $GpuModelCopyWith<$Res> {
  factory _$GpuModelCopyWith(_GpuModel value, $Res Function(_GpuModel) _then) = __$GpuModelCopyWithImpl;
@override @useResult
$Res call({
 double? load, double? tempC, double? clockGhz, double? powerW, double? fanRpm, double? memoryUsedGb, double? memoryTotalGb
});




}
/// @nodoc
class __$GpuModelCopyWithImpl<$Res>
    implements _$GpuModelCopyWith<$Res> {
  __$GpuModelCopyWithImpl(this._self, this._then);

  final _GpuModel _self;
  final $Res Function(_GpuModel) _then;

/// Create a copy of GpuModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? load = freezed,Object? tempC = freezed,Object? clockGhz = freezed,Object? powerW = freezed,Object? fanRpm = freezed,Object? memoryUsedGb = freezed,Object? memoryTotalGb = freezed,}) {
  return _then(_GpuModel(
load: freezed == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,clockGhz: freezed == clockGhz ? _self.clockGhz : clockGhz // ignore: cast_nullable_to_non_nullable
as double?,powerW: freezed == powerW ? _self.powerW : powerW // ignore: cast_nullable_to_non_nullable
as double?,fanRpm: freezed == fanRpm ? _self.fanRpm : fanRpm // ignore: cast_nullable_to_non_nullable
as double?,memoryUsedGb: freezed == memoryUsedGb ? _self.memoryUsedGb : memoryUsedGb // ignore: cast_nullable_to_non_nullable
as double?,memoryTotalGb: freezed == memoryTotalGb ? _self.memoryTotalGb : memoryTotalGb // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$MemoryModel {

 double get usedGb; double get totalGb; double get cachedGb; double get freeGb; List<AppMemoryModel> get apps;
/// Create a copy of MemoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemoryModelCopyWith<MemoryModel> get copyWith => _$MemoryModelCopyWithImpl<MemoryModel>(this as MemoryModel, _$identity);

  /// Serializes this MemoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemoryModel&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb)&&(identical(other.totalGb, totalGb) || other.totalGb == totalGb)&&(identical(other.cachedGb, cachedGb) || other.cachedGb == cachedGb)&&(identical(other.freeGb, freeGb) || other.freeGb == freeGb)&&const DeepCollectionEquality().equals(other.apps, apps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usedGb,totalGb,cachedGb,freeGb,const DeepCollectionEquality().hash(apps));

@override
String toString() {
  return 'MemoryModel(usedGb: $usedGb, totalGb: $totalGb, cachedGb: $cachedGb, freeGb: $freeGb, apps: $apps)';
}


}

/// @nodoc
abstract mixin class $MemoryModelCopyWith<$Res>  {
  factory $MemoryModelCopyWith(MemoryModel value, $Res Function(MemoryModel) _then) = _$MemoryModelCopyWithImpl;
@useResult
$Res call({
 double usedGb, double totalGb, double cachedGb, double freeGb, List<AppMemoryModel> apps
});




}
/// @nodoc
class _$MemoryModelCopyWithImpl<$Res>
    implements $MemoryModelCopyWith<$Res> {
  _$MemoryModelCopyWithImpl(this._self, this._then);

  final MemoryModel _self;
  final $Res Function(MemoryModel) _then;

/// Create a copy of MemoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? usedGb = null,Object? totalGb = null,Object? cachedGb = null,Object? freeGb = null,Object? apps = null,}) {
  return _then(_self.copyWith(
usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,totalGb: null == totalGb ? _self.totalGb : totalGb // ignore: cast_nullable_to_non_nullable
as double,cachedGb: null == cachedGb ? _self.cachedGb : cachedGb // ignore: cast_nullable_to_non_nullable
as double,freeGb: null == freeGb ? _self.freeGb : freeGb // ignore: cast_nullable_to_non_nullable
as double,apps: null == apps ? _self.apps : apps // ignore: cast_nullable_to_non_nullable
as List<AppMemoryModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MemoryModel].
extension MemoryModelPatterns on MemoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemoryModel value)  $default,){
final _that = this;
switch (_that) {
case _MemoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _MemoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double usedGb,  double totalGb,  double cachedGb,  double freeGb,  List<AppMemoryModel> apps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemoryModel() when $default != null:
return $default(_that.usedGb,_that.totalGb,_that.cachedGb,_that.freeGb,_that.apps);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double usedGb,  double totalGb,  double cachedGb,  double freeGb,  List<AppMemoryModel> apps)  $default,) {final _that = this;
switch (_that) {
case _MemoryModel():
return $default(_that.usedGb,_that.totalGb,_that.cachedGb,_that.freeGb,_that.apps);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double usedGb,  double totalGb,  double cachedGb,  double freeGb,  List<AppMemoryModel> apps)?  $default,) {final _that = this;
switch (_that) {
case _MemoryModel() when $default != null:
return $default(_that.usedGb,_that.totalGb,_that.cachedGb,_that.freeGb,_that.apps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemoryModel implements MemoryModel {
  const _MemoryModel({required this.usedGb, required this.totalGb, this.cachedGb = 0, this.freeGb = 0, final  List<AppMemoryModel> apps = const <AppMemoryModel>[]}): _apps = apps;
  factory _MemoryModel.fromJson(Map<String, dynamic> json) => _$MemoryModelFromJson(json);

@override final  double usedGb;
@override final  double totalGb;
@override@JsonKey() final  double cachedGb;
@override@JsonKey() final  double freeGb;
 final  List<AppMemoryModel> _apps;
@override@JsonKey() List<AppMemoryModel> get apps {
  if (_apps is EqualUnmodifiableListView) return _apps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apps);
}


/// Create a copy of MemoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemoryModelCopyWith<_MemoryModel> get copyWith => __$MemoryModelCopyWithImpl<_MemoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemoryModel&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb)&&(identical(other.totalGb, totalGb) || other.totalGb == totalGb)&&(identical(other.cachedGb, cachedGb) || other.cachedGb == cachedGb)&&(identical(other.freeGb, freeGb) || other.freeGb == freeGb)&&const DeepCollectionEquality().equals(other._apps, _apps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,usedGb,totalGb,cachedGb,freeGb,const DeepCollectionEquality().hash(_apps));

@override
String toString() {
  return 'MemoryModel(usedGb: $usedGb, totalGb: $totalGb, cachedGb: $cachedGb, freeGb: $freeGb, apps: $apps)';
}


}

/// @nodoc
abstract mixin class _$MemoryModelCopyWith<$Res> implements $MemoryModelCopyWith<$Res> {
  factory _$MemoryModelCopyWith(_MemoryModel value, $Res Function(_MemoryModel) _then) = __$MemoryModelCopyWithImpl;
@override @useResult
$Res call({
 double usedGb, double totalGb, double cachedGb, double freeGb, List<AppMemoryModel> apps
});




}
/// @nodoc
class __$MemoryModelCopyWithImpl<$Res>
    implements _$MemoryModelCopyWith<$Res> {
  __$MemoryModelCopyWithImpl(this._self, this._then);

  final _MemoryModel _self;
  final $Res Function(_MemoryModel) _then;

/// Create a copy of MemoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? usedGb = null,Object? totalGb = null,Object? cachedGb = null,Object? freeGb = null,Object? apps = null,}) {
  return _then(_MemoryModel(
usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,totalGb: null == totalGb ? _self.totalGb : totalGb // ignore: cast_nullable_to_non_nullable
as double,cachedGb: null == cachedGb ? _self.cachedGb : cachedGb // ignore: cast_nullable_to_non_nullable
as double,freeGb: null == freeGb ? _self.freeGb : freeGb // ignore: cast_nullable_to_non_nullable
as double,apps: null == apps ? _self._apps : apps // ignore: cast_nullable_to_non_nullable
as List<AppMemoryModel>,
  ));
}


}


/// @nodoc
mixin _$AppMemoryModel {

 String get name; double get usedGb;
/// Create a copy of AppMemoryModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppMemoryModelCopyWith<AppMemoryModel> get copyWith => _$AppMemoryModelCopyWithImpl<AppMemoryModel>(this as AppMemoryModel, _$identity);

  /// Serializes this AppMemoryModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppMemoryModel&&(identical(other.name, name) || other.name == name)&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,usedGb);

@override
String toString() {
  return 'AppMemoryModel(name: $name, usedGb: $usedGb)';
}


}

/// @nodoc
abstract mixin class $AppMemoryModelCopyWith<$Res>  {
  factory $AppMemoryModelCopyWith(AppMemoryModel value, $Res Function(AppMemoryModel) _then) = _$AppMemoryModelCopyWithImpl;
@useResult
$Res call({
 String name, double usedGb
});




}
/// @nodoc
class _$AppMemoryModelCopyWithImpl<$Res>
    implements $AppMemoryModelCopyWith<$Res> {
  _$AppMemoryModelCopyWithImpl(this._self, this._then);

  final AppMemoryModel _self;
  final $Res Function(AppMemoryModel) _then;

/// Create a copy of AppMemoryModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? usedGb = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AppMemoryModel].
extension AppMemoryModelPatterns on AppMemoryModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppMemoryModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppMemoryModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppMemoryModel value)  $default,){
final _that = this;
switch (_that) {
case _AppMemoryModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppMemoryModel value)?  $default,){
final _that = this;
switch (_that) {
case _AppMemoryModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double usedGb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppMemoryModel() when $default != null:
return $default(_that.name,_that.usedGb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double usedGb)  $default,) {final _that = this;
switch (_that) {
case _AppMemoryModel():
return $default(_that.name,_that.usedGb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double usedGb)?  $default,) {final _that = this;
switch (_that) {
case _AppMemoryModel() when $default != null:
return $default(_that.name,_that.usedGb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppMemoryModel implements AppMemoryModel {
  const _AppMemoryModel({required this.name, required this.usedGb});
  factory _AppMemoryModel.fromJson(Map<String, dynamic> json) => _$AppMemoryModelFromJson(json);

@override final  String name;
@override final  double usedGb;

/// Create a copy of AppMemoryModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppMemoryModelCopyWith<_AppMemoryModel> get copyWith => __$AppMemoryModelCopyWithImpl<_AppMemoryModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppMemoryModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppMemoryModel&&(identical(other.name, name) || other.name == name)&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,usedGb);

@override
String toString() {
  return 'AppMemoryModel(name: $name, usedGb: $usedGb)';
}


}

/// @nodoc
abstract mixin class _$AppMemoryModelCopyWith<$Res> implements $AppMemoryModelCopyWith<$Res> {
  factory _$AppMemoryModelCopyWith(_AppMemoryModel value, $Res Function(_AppMemoryModel) _then) = __$AppMemoryModelCopyWithImpl;
@override @useResult
$Res call({
 String name, double usedGb
});




}
/// @nodoc
class __$AppMemoryModelCopyWithImpl<$Res>
    implements _$AppMemoryModelCopyWith<$Res> {
  __$AppMemoryModelCopyWithImpl(this._self, this._then);

  final _AppMemoryModel _self;
  final $Res Function(_AppMemoryModel) _then;

/// Create a copy of AppMemoryModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? usedGb = null,}) {
  return _then(_AppMemoryModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$DiskModel {

 List<DriveModel> get drives; double? get readMbS; double? get writeMbS; double? get tempC;
/// Create a copy of DiskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiskModelCopyWith<DiskModel> get copyWith => _$DiskModelCopyWithImpl<DiskModel>(this as DiskModel, _$identity);

  /// Serializes this DiskModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiskModel&&const DeepCollectionEquality().equals(other.drives, drives)&&(identical(other.readMbS, readMbS) || other.readMbS == readMbS)&&(identical(other.writeMbS, writeMbS) || other.writeMbS == writeMbS)&&(identical(other.tempC, tempC) || other.tempC == tempC));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(drives),readMbS,writeMbS,tempC);

@override
String toString() {
  return 'DiskModel(drives: $drives, readMbS: $readMbS, writeMbS: $writeMbS, tempC: $tempC)';
}


}

/// @nodoc
abstract mixin class $DiskModelCopyWith<$Res>  {
  factory $DiskModelCopyWith(DiskModel value, $Res Function(DiskModel) _then) = _$DiskModelCopyWithImpl;
@useResult
$Res call({
 List<DriveModel> drives, double? readMbS, double? writeMbS, double? tempC
});




}
/// @nodoc
class _$DiskModelCopyWithImpl<$Res>
    implements $DiskModelCopyWith<$Res> {
  _$DiskModelCopyWithImpl(this._self, this._then);

  final DiskModel _self;
  final $Res Function(DiskModel) _then;

/// Create a copy of DiskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? drives = null,Object? readMbS = freezed,Object? writeMbS = freezed,Object? tempC = freezed,}) {
  return _then(_self.copyWith(
drives: null == drives ? _self.drives : drives // ignore: cast_nullable_to_non_nullable
as List<DriveModel>,readMbS: freezed == readMbS ? _self.readMbS : readMbS // ignore: cast_nullable_to_non_nullable
as double?,writeMbS: freezed == writeMbS ? _self.writeMbS : writeMbS // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiskModel].
extension DiskModelPatterns on DiskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiskModel value)  $default,){
final _that = this;
switch (_that) {
case _DiskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiskModel value)?  $default,){
final _that = this;
switch (_that) {
case _DiskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DriveModel> drives,  double? readMbS,  double? writeMbS,  double? tempC)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiskModel() when $default != null:
return $default(_that.drives,_that.readMbS,_that.writeMbS,_that.tempC);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DriveModel> drives,  double? readMbS,  double? writeMbS,  double? tempC)  $default,) {final _that = this;
switch (_that) {
case _DiskModel():
return $default(_that.drives,_that.readMbS,_that.writeMbS,_that.tempC);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DriveModel> drives,  double? readMbS,  double? writeMbS,  double? tempC)?  $default,) {final _that = this;
switch (_that) {
case _DiskModel() when $default != null:
return $default(_that.drives,_that.readMbS,_that.writeMbS,_that.tempC);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiskModel implements DiskModel {
  const _DiskModel({final  List<DriveModel> drives = const <DriveModel>[], this.readMbS, this.writeMbS, this.tempC}): _drives = drives;
  factory _DiskModel.fromJson(Map<String, dynamic> json) => _$DiskModelFromJson(json);

 final  List<DriveModel> _drives;
@override@JsonKey() List<DriveModel> get drives {
  if (_drives is EqualUnmodifiableListView) return _drives;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_drives);
}

@override final  double? readMbS;
@override final  double? writeMbS;
@override final  double? tempC;

/// Create a copy of DiskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiskModelCopyWith<_DiskModel> get copyWith => __$DiskModelCopyWithImpl<_DiskModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiskModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiskModel&&const DeepCollectionEquality().equals(other._drives, _drives)&&(identical(other.readMbS, readMbS) || other.readMbS == readMbS)&&(identical(other.writeMbS, writeMbS) || other.writeMbS == writeMbS)&&(identical(other.tempC, tempC) || other.tempC == tempC));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_drives),readMbS,writeMbS,tempC);

@override
String toString() {
  return 'DiskModel(drives: $drives, readMbS: $readMbS, writeMbS: $writeMbS, tempC: $tempC)';
}


}

/// @nodoc
abstract mixin class _$DiskModelCopyWith<$Res> implements $DiskModelCopyWith<$Res> {
  factory _$DiskModelCopyWith(_DiskModel value, $Res Function(_DiskModel) _then) = __$DiskModelCopyWithImpl;
@override @useResult
$Res call({
 List<DriveModel> drives, double? readMbS, double? writeMbS, double? tempC
});




}
/// @nodoc
class __$DiskModelCopyWithImpl<$Res>
    implements _$DiskModelCopyWith<$Res> {
  __$DiskModelCopyWithImpl(this._self, this._then);

  final _DiskModel _self;
  final $Res Function(_DiskModel) _then;

/// Create a copy of DiskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? drives = null,Object? readMbS = freezed,Object? writeMbS = freezed,Object? tempC = freezed,}) {
  return _then(_DiskModel(
drives: null == drives ? _self._drives : drives // ignore: cast_nullable_to_non_nullable
as List<DriveModel>,readMbS: freezed == readMbS ? _self.readMbS : readMbS // ignore: cast_nullable_to_non_nullable
as double?,writeMbS: freezed == writeMbS ? _self.writeMbS : writeMbS // ignore: cast_nullable_to_non_nullable
as double?,tempC: freezed == tempC ? _self.tempC : tempC // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$DriveModel {

 String get name; double get usedGb; double get totalGb;
/// Create a copy of DriveModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DriveModelCopyWith<DriveModel> get copyWith => _$DriveModelCopyWithImpl<DriveModel>(this as DriveModel, _$identity);

  /// Serializes this DriveModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DriveModel&&(identical(other.name, name) || other.name == name)&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb)&&(identical(other.totalGb, totalGb) || other.totalGb == totalGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,usedGb,totalGb);

@override
String toString() {
  return 'DriveModel(name: $name, usedGb: $usedGb, totalGb: $totalGb)';
}


}

/// @nodoc
abstract mixin class $DriveModelCopyWith<$Res>  {
  factory $DriveModelCopyWith(DriveModel value, $Res Function(DriveModel) _then) = _$DriveModelCopyWithImpl;
@useResult
$Res call({
 String name, double usedGb, double totalGb
});




}
/// @nodoc
class _$DriveModelCopyWithImpl<$Res>
    implements $DriveModelCopyWith<$Res> {
  _$DriveModelCopyWithImpl(this._self, this._then);

  final DriveModel _self;
  final $Res Function(DriveModel) _then;

/// Create a copy of DriveModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? usedGb = null,Object? totalGb = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,totalGb: null == totalGb ? _self.totalGb : totalGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DriveModel].
extension DriveModelPatterns on DriveModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DriveModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DriveModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DriveModel value)  $default,){
final _that = this;
switch (_that) {
case _DriveModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DriveModel value)?  $default,){
final _that = this;
switch (_that) {
case _DriveModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double usedGb,  double totalGb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DriveModel() when $default != null:
return $default(_that.name,_that.usedGb,_that.totalGb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double usedGb,  double totalGb)  $default,) {final _that = this;
switch (_that) {
case _DriveModel():
return $default(_that.name,_that.usedGb,_that.totalGb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double usedGb,  double totalGb)?  $default,) {final _that = this;
switch (_that) {
case _DriveModel() when $default != null:
return $default(_that.name,_that.usedGb,_that.totalGb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DriveModel implements DriveModel {
  const _DriveModel({required this.name, required this.usedGb, required this.totalGb});
  factory _DriveModel.fromJson(Map<String, dynamic> json) => _$DriveModelFromJson(json);

@override final  String name;
@override final  double usedGb;
@override final  double totalGb;

/// Create a copy of DriveModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DriveModelCopyWith<_DriveModel> get copyWith => __$DriveModelCopyWithImpl<_DriveModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DriveModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DriveModel&&(identical(other.name, name) || other.name == name)&&(identical(other.usedGb, usedGb) || other.usedGb == usedGb)&&(identical(other.totalGb, totalGb) || other.totalGb == totalGb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,usedGb,totalGb);

@override
String toString() {
  return 'DriveModel(name: $name, usedGb: $usedGb, totalGb: $totalGb)';
}


}

/// @nodoc
abstract mixin class _$DriveModelCopyWith<$Res> implements $DriveModelCopyWith<$Res> {
  factory _$DriveModelCopyWith(_DriveModel value, $Res Function(_DriveModel) _then) = __$DriveModelCopyWithImpl;
@override @useResult
$Res call({
 String name, double usedGb, double totalGb
});




}
/// @nodoc
class __$DriveModelCopyWithImpl<$Res>
    implements _$DriveModelCopyWith<$Res> {
  __$DriveModelCopyWithImpl(this._self, this._then);

  final _DriveModel _self;
  final $Res Function(_DriveModel) _then;

/// Create a copy of DriveModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? usedGb = null,Object? totalGb = null,}) {
  return _then(_DriveModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,usedGb: null == usedGb ? _self.usedGb : usedGb // ignore: cast_nullable_to_non_nullable
as double,totalGb: null == totalGb ? _self.totalGb : totalGb // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$NetworkModel {

 double get downMbitS; double get upMbitS; double? get pingMs;
/// Create a copy of NetworkModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NetworkModelCopyWith<NetworkModel> get copyWith => _$NetworkModelCopyWithImpl<NetworkModel>(this as NetworkModel, _$identity);

  /// Serializes this NetworkModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkModel&&(identical(other.downMbitS, downMbitS) || other.downMbitS == downMbitS)&&(identical(other.upMbitS, upMbitS) || other.upMbitS == upMbitS)&&(identical(other.pingMs, pingMs) || other.pingMs == pingMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,downMbitS,upMbitS,pingMs);

@override
String toString() {
  return 'NetworkModel(downMbitS: $downMbitS, upMbitS: $upMbitS, pingMs: $pingMs)';
}


}

/// @nodoc
abstract mixin class $NetworkModelCopyWith<$Res>  {
  factory $NetworkModelCopyWith(NetworkModel value, $Res Function(NetworkModel) _then) = _$NetworkModelCopyWithImpl;
@useResult
$Res call({
 double downMbitS, double upMbitS, double? pingMs
});




}
/// @nodoc
class _$NetworkModelCopyWithImpl<$Res>
    implements $NetworkModelCopyWith<$Res> {
  _$NetworkModelCopyWithImpl(this._self, this._then);

  final NetworkModel _self;
  final $Res Function(NetworkModel) _then;

/// Create a copy of NetworkModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? downMbitS = null,Object? upMbitS = null,Object? pingMs = freezed,}) {
  return _then(_self.copyWith(
downMbitS: null == downMbitS ? _self.downMbitS : downMbitS // ignore: cast_nullable_to_non_nullable
as double,upMbitS: null == upMbitS ? _self.upMbitS : upMbitS // ignore: cast_nullable_to_non_nullable
as double,pingMs: freezed == pingMs ? _self.pingMs : pingMs // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [NetworkModel].
extension NetworkModelPatterns on NetworkModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NetworkModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NetworkModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NetworkModel value)  $default,){
final _that = this;
switch (_that) {
case _NetworkModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NetworkModel value)?  $default,){
final _that = this;
switch (_that) {
case _NetworkModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double downMbitS,  double upMbitS,  double? pingMs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NetworkModel() when $default != null:
return $default(_that.downMbitS,_that.upMbitS,_that.pingMs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double downMbitS,  double upMbitS,  double? pingMs)  $default,) {final _that = this;
switch (_that) {
case _NetworkModel():
return $default(_that.downMbitS,_that.upMbitS,_that.pingMs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double downMbitS,  double upMbitS,  double? pingMs)?  $default,) {final _that = this;
switch (_that) {
case _NetworkModel() when $default != null:
return $default(_that.downMbitS,_that.upMbitS,_that.pingMs);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NetworkModel implements NetworkModel {
  const _NetworkModel({required this.downMbitS, required this.upMbitS, this.pingMs});
  factory _NetworkModel.fromJson(Map<String, dynamic> json) => _$NetworkModelFromJson(json);

@override final  double downMbitS;
@override final  double upMbitS;
@override final  double? pingMs;

/// Create a copy of NetworkModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NetworkModelCopyWith<_NetworkModel> get copyWith => __$NetworkModelCopyWithImpl<_NetworkModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NetworkModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NetworkModel&&(identical(other.downMbitS, downMbitS) || other.downMbitS == downMbitS)&&(identical(other.upMbitS, upMbitS) || other.upMbitS == upMbitS)&&(identical(other.pingMs, pingMs) || other.pingMs == pingMs));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,downMbitS,upMbitS,pingMs);

@override
String toString() {
  return 'NetworkModel(downMbitS: $downMbitS, upMbitS: $upMbitS, pingMs: $pingMs)';
}


}

/// @nodoc
abstract mixin class _$NetworkModelCopyWith<$Res> implements $NetworkModelCopyWith<$Res> {
  factory _$NetworkModelCopyWith(_NetworkModel value, $Res Function(_NetworkModel) _then) = __$NetworkModelCopyWithImpl;
@override @useResult
$Res call({
 double downMbitS, double upMbitS, double? pingMs
});




}
/// @nodoc
class __$NetworkModelCopyWithImpl<$Res>
    implements _$NetworkModelCopyWith<$Res> {
  __$NetworkModelCopyWithImpl(this._self, this._then);

  final _NetworkModel _self;
  final $Res Function(_NetworkModel) _then;

/// Create a copy of NetworkModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? downMbitS = null,Object? upMbitS = null,Object? pingMs = freezed,}) {
  return _then(_NetworkModel(
downMbitS: null == downMbitS ? _self.downMbitS : downMbitS // ignore: cast_nullable_to_non_nullable
as double,upMbitS: null == upMbitS ? _self.upMbitS : upMbitS // ignore: cast_nullable_to_non_nullable
as double,pingMs: freezed == pingMs ? _self.pingMs : pingMs // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
