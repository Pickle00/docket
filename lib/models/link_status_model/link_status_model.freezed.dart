// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_status_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhoneLinkStatusModel {

 String get phoneName; PhoneLinkPhase get phase; bool get visible; List<String> get addresses; List<PairedPcModel> get pairedPcs; String? get pcId; String? get pcName; String? get code; bool get confirmedHere;
/// Create a copy of PhoneLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhoneLinkStatusModelCopyWith<PhoneLinkStatusModel> get copyWith => _$PhoneLinkStatusModelCopyWithImpl<PhoneLinkStatusModel>(this as PhoneLinkStatusModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhoneLinkStatusModel&&(identical(other.phoneName, phoneName) || other.phoneName == phoneName)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.visible, visible) || other.visible == visible)&&const DeepCollectionEquality().equals(other.addresses, addresses)&&const DeepCollectionEquality().equals(other.pairedPcs, pairedPcs)&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.pcName, pcName) || other.pcName == pcName)&&(identical(other.code, code) || other.code == code)&&(identical(other.confirmedHere, confirmedHere) || other.confirmedHere == confirmedHere));
}


@override
int get hashCode => Object.hash(runtimeType,phoneName,phase,visible,const DeepCollectionEquality().hash(addresses),const DeepCollectionEquality().hash(pairedPcs),pcId,pcName,code,confirmedHere);

@override
String toString() {
  return 'PhoneLinkStatusModel(phoneName: $phoneName, phase: $phase, visible: $visible, addresses: $addresses, pairedPcs: $pairedPcs, pcId: $pcId, pcName: $pcName, code: $code, confirmedHere: $confirmedHere)';
}


}

/// @nodoc
abstract mixin class $PhoneLinkStatusModelCopyWith<$Res>  {
  factory $PhoneLinkStatusModelCopyWith(PhoneLinkStatusModel value, $Res Function(PhoneLinkStatusModel) _then) = _$PhoneLinkStatusModelCopyWithImpl;
@useResult
$Res call({
 String phoneName, PhoneLinkPhase phase, bool visible, List<String> addresses, List<PairedPcModel> pairedPcs, String? pcId, String? pcName, String? code, bool confirmedHere
});




}
/// @nodoc
class _$PhoneLinkStatusModelCopyWithImpl<$Res>
    implements $PhoneLinkStatusModelCopyWith<$Res> {
  _$PhoneLinkStatusModelCopyWithImpl(this._self, this._then);

  final PhoneLinkStatusModel _self;
  final $Res Function(PhoneLinkStatusModel) _then;

/// Create a copy of PhoneLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phoneName = null,Object? phase = null,Object? visible = null,Object? addresses = null,Object? pairedPcs = null,Object? pcId = freezed,Object? pcName = freezed,Object? code = freezed,Object? confirmedHere = null,}) {
  return _then(_self.copyWith(
phoneName: null == phoneName ? _self.phoneName : phoneName // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as PhoneLinkPhase,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,addresses: null == addresses ? _self.addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<String>,pairedPcs: null == pairedPcs ? _self.pairedPcs : pairedPcs // ignore: cast_nullable_to_non_nullable
as List<PairedPcModel>,pcId: freezed == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String?,pcName: freezed == pcName ? _self.pcName : pcName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,confirmedHere: null == confirmedHere ? _self.confirmedHere : confirmedHere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PhoneLinkStatusModel].
extension PhoneLinkStatusModelPatterns on PhoneLinkStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhoneLinkStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhoneLinkStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhoneLinkStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _PhoneLinkStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhoneLinkStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _PhoneLinkStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phoneName,  PhoneLinkPhase phase,  bool visible,  List<String> addresses,  List<PairedPcModel> pairedPcs,  String? pcId,  String? pcName,  String? code,  bool confirmedHere)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhoneLinkStatusModel() when $default != null:
return $default(_that.phoneName,_that.phase,_that.visible,_that.addresses,_that.pairedPcs,_that.pcId,_that.pcName,_that.code,_that.confirmedHere);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phoneName,  PhoneLinkPhase phase,  bool visible,  List<String> addresses,  List<PairedPcModel> pairedPcs,  String? pcId,  String? pcName,  String? code,  bool confirmedHere)  $default,) {final _that = this;
switch (_that) {
case _PhoneLinkStatusModel():
return $default(_that.phoneName,_that.phase,_that.visible,_that.addresses,_that.pairedPcs,_that.pcId,_that.pcName,_that.code,_that.confirmedHere);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phoneName,  PhoneLinkPhase phase,  bool visible,  List<String> addresses,  List<PairedPcModel> pairedPcs,  String? pcId,  String? pcName,  String? code,  bool confirmedHere)?  $default,) {final _that = this;
switch (_that) {
case _PhoneLinkStatusModel() when $default != null:
return $default(_that.phoneName,_that.phase,_that.visible,_that.addresses,_that.pairedPcs,_that.pcId,_that.pcName,_that.code,_that.confirmedHere);case _:
  return null;

}
}

}

/// @nodoc


class _PhoneLinkStatusModel implements PhoneLinkStatusModel {
  const _PhoneLinkStatusModel({required this.phoneName, required this.phase, required this.visible, required final  List<String> addresses, required final  List<PairedPcModel> pairedPcs, this.pcId, this.pcName, this.code, this.confirmedHere = false}): _addresses = addresses,_pairedPcs = pairedPcs;
  

@override final  String phoneName;
@override final  PhoneLinkPhase phase;
@override final  bool visible;
 final  List<String> _addresses;
@override List<String> get addresses {
  if (_addresses is EqualUnmodifiableListView) return _addresses;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addresses);
}

 final  List<PairedPcModel> _pairedPcs;
@override List<PairedPcModel> get pairedPcs {
  if (_pairedPcs is EqualUnmodifiableListView) return _pairedPcs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pairedPcs);
}

@override final  String? pcId;
@override final  String? pcName;
@override final  String? code;
@override@JsonKey() final  bool confirmedHere;

/// Create a copy of PhoneLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhoneLinkStatusModelCopyWith<_PhoneLinkStatusModel> get copyWith => __$PhoneLinkStatusModelCopyWithImpl<_PhoneLinkStatusModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhoneLinkStatusModel&&(identical(other.phoneName, phoneName) || other.phoneName == phoneName)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.visible, visible) || other.visible == visible)&&const DeepCollectionEquality().equals(other._addresses, _addresses)&&const DeepCollectionEquality().equals(other._pairedPcs, _pairedPcs)&&(identical(other.pcId, pcId) || other.pcId == pcId)&&(identical(other.pcName, pcName) || other.pcName == pcName)&&(identical(other.code, code) || other.code == code)&&(identical(other.confirmedHere, confirmedHere) || other.confirmedHere == confirmedHere));
}


@override
int get hashCode => Object.hash(runtimeType,phoneName,phase,visible,const DeepCollectionEquality().hash(_addresses),const DeepCollectionEquality().hash(_pairedPcs),pcId,pcName,code,confirmedHere);

@override
String toString() {
  return 'PhoneLinkStatusModel(phoneName: $phoneName, phase: $phase, visible: $visible, addresses: $addresses, pairedPcs: $pairedPcs, pcId: $pcId, pcName: $pcName, code: $code, confirmedHere: $confirmedHere)';
}


}

/// @nodoc
abstract mixin class _$PhoneLinkStatusModelCopyWith<$Res> implements $PhoneLinkStatusModelCopyWith<$Res> {
  factory _$PhoneLinkStatusModelCopyWith(_PhoneLinkStatusModel value, $Res Function(_PhoneLinkStatusModel) _then) = __$PhoneLinkStatusModelCopyWithImpl;
@override @useResult
$Res call({
 String phoneName, PhoneLinkPhase phase, bool visible, List<String> addresses, List<PairedPcModel> pairedPcs, String? pcId, String? pcName, String? code, bool confirmedHere
});




}
/// @nodoc
class __$PhoneLinkStatusModelCopyWithImpl<$Res>
    implements _$PhoneLinkStatusModelCopyWith<$Res> {
  __$PhoneLinkStatusModelCopyWithImpl(this._self, this._then);

  final _PhoneLinkStatusModel _self;
  final $Res Function(_PhoneLinkStatusModel) _then;

/// Create a copy of PhoneLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phoneName = null,Object? phase = null,Object? visible = null,Object? addresses = null,Object? pairedPcs = null,Object? pcId = freezed,Object? pcName = freezed,Object? code = freezed,Object? confirmedHere = null,}) {
  return _then(_PhoneLinkStatusModel(
phoneName: null == phoneName ? _self.phoneName : phoneName // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as PhoneLinkPhase,visible: null == visible ? _self.visible : visible // ignore: cast_nullable_to_non_nullable
as bool,addresses: null == addresses ? _self._addresses : addresses // ignore: cast_nullable_to_non_nullable
as List<String>,pairedPcs: null == pairedPcs ? _self._pairedPcs : pairedPcs // ignore: cast_nullable_to_non_nullable
as List<PairedPcModel>,pcId: freezed == pcId ? _self.pcId : pcId // ignore: cast_nullable_to_non_nullable
as String?,pcName: freezed == pcName ? _self.pcName : pcName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,confirmedHere: null == confirmedHere ? _self.confirmedHere : confirmedHere // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$DesktopLinkStatusModel {

 DesktopLinkPhase get phase; List<DiscoveredPhoneModel> get nearby; List<PairedPhoneModel> get pairedPhones; String? get phoneId; String? get phoneName; String? get code; bool get confirmedHere; DesktopLinkProblem? get problem;
/// Create a copy of DesktopLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopLinkStatusModelCopyWith<DesktopLinkStatusModel> get copyWith => _$DesktopLinkStatusModelCopyWithImpl<DesktopLinkStatusModel>(this as DesktopLinkStatusModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkStatusModel&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other.nearby, nearby)&&const DeepCollectionEquality().equals(other.pairedPhones, pairedPhones)&&(identical(other.phoneId, phoneId) || other.phoneId == phoneId)&&(identical(other.phoneName, phoneName) || other.phoneName == phoneName)&&(identical(other.code, code) || other.code == code)&&(identical(other.confirmedHere, confirmedHere) || other.confirmedHere == confirmedHere)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(nearby),const DeepCollectionEquality().hash(pairedPhones),phoneId,phoneName,code,confirmedHere,problem);

@override
String toString() {
  return 'DesktopLinkStatusModel(phase: $phase, nearby: $nearby, pairedPhones: $pairedPhones, phoneId: $phoneId, phoneName: $phoneName, code: $code, confirmedHere: $confirmedHere, problem: $problem)';
}


}

/// @nodoc
abstract mixin class $DesktopLinkStatusModelCopyWith<$Res>  {
  factory $DesktopLinkStatusModelCopyWith(DesktopLinkStatusModel value, $Res Function(DesktopLinkStatusModel) _then) = _$DesktopLinkStatusModelCopyWithImpl;
@useResult
$Res call({
 DesktopLinkPhase phase, List<DiscoveredPhoneModel> nearby, List<PairedPhoneModel> pairedPhones, String? phoneId, String? phoneName, String? code, bool confirmedHere, DesktopLinkProblem? problem
});




}
/// @nodoc
class _$DesktopLinkStatusModelCopyWithImpl<$Res>
    implements $DesktopLinkStatusModelCopyWith<$Res> {
  _$DesktopLinkStatusModelCopyWithImpl(this._self, this._then);

  final DesktopLinkStatusModel _self;
  final $Res Function(DesktopLinkStatusModel) _then;

/// Create a copy of DesktopLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? nearby = null,Object? pairedPhones = null,Object? phoneId = freezed,Object? phoneName = freezed,Object? code = freezed,Object? confirmedHere = null,Object? problem = freezed,}) {
  return _then(_self.copyWith(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DesktopLinkPhase,nearby: null == nearby ? _self.nearby : nearby // ignore: cast_nullable_to_non_nullable
as List<DiscoveredPhoneModel>,pairedPhones: null == pairedPhones ? _self.pairedPhones : pairedPhones // ignore: cast_nullable_to_non_nullable
as List<PairedPhoneModel>,phoneId: freezed == phoneId ? _self.phoneId : phoneId // ignore: cast_nullable_to_non_nullable
as String?,phoneName: freezed == phoneName ? _self.phoneName : phoneName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,confirmedHere: null == confirmedHere ? _self.confirmedHere : confirmedHere // ignore: cast_nullable_to_non_nullable
as bool,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as DesktopLinkProblem?,
  ));
}

}


/// Adds pattern-matching-related methods to [DesktopLinkStatusModel].
extension DesktopLinkStatusModelPatterns on DesktopLinkStatusModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DesktopLinkStatusModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DesktopLinkStatusModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DesktopLinkStatusModel value)  $default,){
final _that = this;
switch (_that) {
case _DesktopLinkStatusModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DesktopLinkStatusModel value)?  $default,){
final _that = this;
switch (_that) {
case _DesktopLinkStatusModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DesktopLinkPhase phase,  List<DiscoveredPhoneModel> nearby,  List<PairedPhoneModel> pairedPhones,  String? phoneId,  String? phoneName,  String? code,  bool confirmedHere,  DesktopLinkProblem? problem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DesktopLinkStatusModel() when $default != null:
return $default(_that.phase,_that.nearby,_that.pairedPhones,_that.phoneId,_that.phoneName,_that.code,_that.confirmedHere,_that.problem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DesktopLinkPhase phase,  List<DiscoveredPhoneModel> nearby,  List<PairedPhoneModel> pairedPhones,  String? phoneId,  String? phoneName,  String? code,  bool confirmedHere,  DesktopLinkProblem? problem)  $default,) {final _that = this;
switch (_that) {
case _DesktopLinkStatusModel():
return $default(_that.phase,_that.nearby,_that.pairedPhones,_that.phoneId,_that.phoneName,_that.code,_that.confirmedHere,_that.problem);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DesktopLinkPhase phase,  List<DiscoveredPhoneModel> nearby,  List<PairedPhoneModel> pairedPhones,  String? phoneId,  String? phoneName,  String? code,  bool confirmedHere,  DesktopLinkProblem? problem)?  $default,) {final _that = this;
switch (_that) {
case _DesktopLinkStatusModel() when $default != null:
return $default(_that.phase,_that.nearby,_that.pairedPhones,_that.phoneId,_that.phoneName,_that.code,_that.confirmedHere,_that.problem);case _:
  return null;

}
}

}

/// @nodoc


class _DesktopLinkStatusModel implements DesktopLinkStatusModel {
  const _DesktopLinkStatusModel({required this.phase, required final  List<DiscoveredPhoneModel> nearby, required final  List<PairedPhoneModel> pairedPhones, this.phoneId, this.phoneName, this.code, this.confirmedHere = false, this.problem}): _nearby = nearby,_pairedPhones = pairedPhones;
  

@override final  DesktopLinkPhase phase;
 final  List<DiscoveredPhoneModel> _nearby;
@override List<DiscoveredPhoneModel> get nearby {
  if (_nearby is EqualUnmodifiableListView) return _nearby;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nearby);
}

 final  List<PairedPhoneModel> _pairedPhones;
@override List<PairedPhoneModel> get pairedPhones {
  if (_pairedPhones is EqualUnmodifiableListView) return _pairedPhones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pairedPhones);
}

@override final  String? phoneId;
@override final  String? phoneName;
@override final  String? code;
@override@JsonKey() final  bool confirmedHere;
@override final  DesktopLinkProblem? problem;

/// Create a copy of DesktopLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DesktopLinkStatusModelCopyWith<_DesktopLinkStatusModel> get copyWith => __$DesktopLinkStatusModelCopyWithImpl<_DesktopLinkStatusModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DesktopLinkStatusModel&&(identical(other.phase, phase) || other.phase == phase)&&const DeepCollectionEquality().equals(other._nearby, _nearby)&&const DeepCollectionEquality().equals(other._pairedPhones, _pairedPhones)&&(identical(other.phoneId, phoneId) || other.phoneId == phoneId)&&(identical(other.phoneName, phoneName) || other.phoneName == phoneName)&&(identical(other.code, code) || other.code == code)&&(identical(other.confirmedHere, confirmedHere) || other.confirmedHere == confirmedHere)&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode => Object.hash(runtimeType,phase,const DeepCollectionEquality().hash(_nearby),const DeepCollectionEquality().hash(_pairedPhones),phoneId,phoneName,code,confirmedHere,problem);

@override
String toString() {
  return 'DesktopLinkStatusModel(phase: $phase, nearby: $nearby, pairedPhones: $pairedPhones, phoneId: $phoneId, phoneName: $phoneName, code: $code, confirmedHere: $confirmedHere, problem: $problem)';
}


}

/// @nodoc
abstract mixin class _$DesktopLinkStatusModelCopyWith<$Res> implements $DesktopLinkStatusModelCopyWith<$Res> {
  factory _$DesktopLinkStatusModelCopyWith(_DesktopLinkStatusModel value, $Res Function(_DesktopLinkStatusModel) _then) = __$DesktopLinkStatusModelCopyWithImpl;
@override @useResult
$Res call({
 DesktopLinkPhase phase, List<DiscoveredPhoneModel> nearby, List<PairedPhoneModel> pairedPhones, String? phoneId, String? phoneName, String? code, bool confirmedHere, DesktopLinkProblem? problem
});




}
/// @nodoc
class __$DesktopLinkStatusModelCopyWithImpl<$Res>
    implements _$DesktopLinkStatusModelCopyWith<$Res> {
  __$DesktopLinkStatusModelCopyWithImpl(this._self, this._then);

  final _DesktopLinkStatusModel _self;
  final $Res Function(_DesktopLinkStatusModel) _then;

/// Create a copy of DesktopLinkStatusModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? nearby = null,Object? pairedPhones = null,Object? phoneId = freezed,Object? phoneName = freezed,Object? code = freezed,Object? confirmedHere = null,Object? problem = freezed,}) {
  return _then(_DesktopLinkStatusModel(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as DesktopLinkPhase,nearby: null == nearby ? _self._nearby : nearby // ignore: cast_nullable_to_non_nullable
as List<DiscoveredPhoneModel>,pairedPhones: null == pairedPhones ? _self._pairedPhones : pairedPhones // ignore: cast_nullable_to_non_nullable
as List<PairedPhoneModel>,phoneId: freezed == phoneId ? _self.phoneId : phoneId // ignore: cast_nullable_to_non_nullable
as String?,phoneName: freezed == phoneName ? _self.phoneName : phoneName // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,confirmedHere: null == confirmedHere ? _self.confirmedHere : confirmedHere // ignore: cast_nullable_to_non_nullable
as bool,problem: freezed == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as DesktopLinkProblem?,
  ));
}


}

// dart format on
