// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desktop_link_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DesktopLinkEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkEvent()';
}


}

/// @nodoc
class $DesktopLinkEventCopyWith<$Res>  {
$DesktopLinkEventCopyWith(DesktopLinkEvent _, $Res Function(DesktopLinkEvent) __);
}


/// Adds pattern-matching-related methods to [DesktopLinkEvent].
extension DesktopLinkEventPatterns on DesktopLinkEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DesktopLinkStarted value)?  started,TResult Function( DesktopPhoneSelected value)?  phoneSelected,TResult Function( DesktopAddressSubmitted value)?  addressSubmitted,TResult Function( DesktopPairedPhoneSelected value)?  pairedPhoneSelected,TResult Function( DesktopCodeConfirmed value)?  codeConfirmed,TResult Function( DesktopDisconnected value)?  disconnected,TResult Function( DesktopPairAgainRequested value)?  pairAgainRequested,TResult Function( DesktopPhoneForgotten value)?  phoneForgotten,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DesktopLinkStarted() when started != null:
return started(_that);case DesktopPhoneSelected() when phoneSelected != null:
return phoneSelected(_that);case DesktopAddressSubmitted() when addressSubmitted != null:
return addressSubmitted(_that);case DesktopPairedPhoneSelected() when pairedPhoneSelected != null:
return pairedPhoneSelected(_that);case DesktopCodeConfirmed() when codeConfirmed != null:
return codeConfirmed(_that);case DesktopDisconnected() when disconnected != null:
return disconnected(_that);case DesktopPairAgainRequested() when pairAgainRequested != null:
return pairAgainRequested(_that);case DesktopPhoneForgotten() when phoneForgotten != null:
return phoneForgotten(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DesktopLinkStarted value)  started,required TResult Function( DesktopPhoneSelected value)  phoneSelected,required TResult Function( DesktopAddressSubmitted value)  addressSubmitted,required TResult Function( DesktopPairedPhoneSelected value)  pairedPhoneSelected,required TResult Function( DesktopCodeConfirmed value)  codeConfirmed,required TResult Function( DesktopDisconnected value)  disconnected,required TResult Function( DesktopPairAgainRequested value)  pairAgainRequested,required TResult Function( DesktopPhoneForgotten value)  phoneForgotten,}){
final _that = this;
switch (_that) {
case DesktopLinkStarted():
return started(_that);case DesktopPhoneSelected():
return phoneSelected(_that);case DesktopAddressSubmitted():
return addressSubmitted(_that);case DesktopPairedPhoneSelected():
return pairedPhoneSelected(_that);case DesktopCodeConfirmed():
return codeConfirmed(_that);case DesktopDisconnected():
return disconnected(_that);case DesktopPairAgainRequested():
return pairAgainRequested(_that);case DesktopPhoneForgotten():
return phoneForgotten(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DesktopLinkStarted value)?  started,TResult? Function( DesktopPhoneSelected value)?  phoneSelected,TResult? Function( DesktopAddressSubmitted value)?  addressSubmitted,TResult? Function( DesktopPairedPhoneSelected value)?  pairedPhoneSelected,TResult? Function( DesktopCodeConfirmed value)?  codeConfirmed,TResult? Function( DesktopDisconnected value)?  disconnected,TResult? Function( DesktopPairAgainRequested value)?  pairAgainRequested,TResult? Function( DesktopPhoneForgotten value)?  phoneForgotten,}){
final _that = this;
switch (_that) {
case DesktopLinkStarted() when started != null:
return started(_that);case DesktopPhoneSelected() when phoneSelected != null:
return phoneSelected(_that);case DesktopAddressSubmitted() when addressSubmitted != null:
return addressSubmitted(_that);case DesktopPairedPhoneSelected() when pairedPhoneSelected != null:
return pairedPhoneSelected(_that);case DesktopCodeConfirmed() when codeConfirmed != null:
return codeConfirmed(_that);case DesktopDisconnected() when disconnected != null:
return disconnected(_that);case DesktopPairAgainRequested() when pairAgainRequested != null:
return pairAgainRequested(_that);case DesktopPhoneForgotten() when phoneForgotten != null:
return phoneForgotten(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( DiscoveredPhoneModel phone)?  phoneSelected,TResult Function( String address)?  addressSubmitted,TResult Function( String id)?  pairedPhoneSelected,TResult Function()?  codeConfirmed,TResult Function()?  disconnected,TResult Function()?  pairAgainRequested,TResult Function( String id)?  phoneForgotten,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DesktopLinkStarted() when started != null:
return started();case DesktopPhoneSelected() when phoneSelected != null:
return phoneSelected(_that.phone);case DesktopAddressSubmitted() when addressSubmitted != null:
return addressSubmitted(_that.address);case DesktopPairedPhoneSelected() when pairedPhoneSelected != null:
return pairedPhoneSelected(_that.id);case DesktopCodeConfirmed() when codeConfirmed != null:
return codeConfirmed();case DesktopDisconnected() when disconnected != null:
return disconnected();case DesktopPairAgainRequested() when pairAgainRequested != null:
return pairAgainRequested();case DesktopPhoneForgotten() when phoneForgotten != null:
return phoneForgotten(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( DiscoveredPhoneModel phone)  phoneSelected,required TResult Function( String address)  addressSubmitted,required TResult Function( String id)  pairedPhoneSelected,required TResult Function()  codeConfirmed,required TResult Function()  disconnected,required TResult Function()  pairAgainRequested,required TResult Function( String id)  phoneForgotten,}) {final _that = this;
switch (_that) {
case DesktopLinkStarted():
return started();case DesktopPhoneSelected():
return phoneSelected(_that.phone);case DesktopAddressSubmitted():
return addressSubmitted(_that.address);case DesktopPairedPhoneSelected():
return pairedPhoneSelected(_that.id);case DesktopCodeConfirmed():
return codeConfirmed();case DesktopDisconnected():
return disconnected();case DesktopPairAgainRequested():
return pairAgainRequested();case DesktopPhoneForgotten():
return phoneForgotten(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( DiscoveredPhoneModel phone)?  phoneSelected,TResult? Function( String address)?  addressSubmitted,TResult? Function( String id)?  pairedPhoneSelected,TResult? Function()?  codeConfirmed,TResult? Function()?  disconnected,TResult? Function()?  pairAgainRequested,TResult? Function( String id)?  phoneForgotten,}) {final _that = this;
switch (_that) {
case DesktopLinkStarted() when started != null:
return started();case DesktopPhoneSelected() when phoneSelected != null:
return phoneSelected(_that.phone);case DesktopAddressSubmitted() when addressSubmitted != null:
return addressSubmitted(_that.address);case DesktopPairedPhoneSelected() when pairedPhoneSelected != null:
return pairedPhoneSelected(_that.id);case DesktopCodeConfirmed() when codeConfirmed != null:
return codeConfirmed();case DesktopDisconnected() when disconnected != null:
return disconnected();case DesktopPairAgainRequested() when pairAgainRequested != null:
return pairAgainRequested();case DesktopPhoneForgotten() when phoneForgotten != null:
return phoneForgotten(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class DesktopLinkStarted implements DesktopLinkEvent {
  const DesktopLinkStarted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkStarted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkEvent.started()';
}


}




/// @nodoc


class DesktopPhoneSelected implements DesktopLinkEvent {
  const DesktopPhoneSelected({required this.phone});
  

 final  DiscoveredPhoneModel phone;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopPhoneSelectedCopyWith<DesktopPhoneSelected> get copyWith => _$DesktopPhoneSelectedCopyWithImpl<DesktopPhoneSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopPhoneSelected&&(identical(other.phone, phone) || other.phone == phone));
}


@override
int get hashCode => Object.hash(runtimeType,phone);

@override
String toString() {
  return 'DesktopLinkEvent.phoneSelected(phone: $phone)';
}


}

/// @nodoc
abstract mixin class $DesktopPhoneSelectedCopyWith<$Res> implements $DesktopLinkEventCopyWith<$Res> {
  factory $DesktopPhoneSelectedCopyWith(DesktopPhoneSelected value, $Res Function(DesktopPhoneSelected) _then) = _$DesktopPhoneSelectedCopyWithImpl;
@useResult
$Res call({
 DiscoveredPhoneModel phone
});


$DiscoveredPhoneModelCopyWith<$Res> get phone;

}
/// @nodoc
class _$DesktopPhoneSelectedCopyWithImpl<$Res>
    implements $DesktopPhoneSelectedCopyWith<$Res> {
  _$DesktopPhoneSelectedCopyWithImpl(this._self, this._then);

  final DesktopPhoneSelected _self;
  final $Res Function(DesktopPhoneSelected) _then;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phone = null,}) {
  return _then(DesktopPhoneSelected(
phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as DiscoveredPhoneModel,
  ));
}

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscoveredPhoneModelCopyWith<$Res> get phone {
  
  return $DiscoveredPhoneModelCopyWith<$Res>(_self.phone, (value) {
    return _then(_self.copyWith(phone: value));
  });
}
}

/// @nodoc


class DesktopAddressSubmitted implements DesktopLinkEvent {
  const DesktopAddressSubmitted({required this.address});
  

 final  String address;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopAddressSubmittedCopyWith<DesktopAddressSubmitted> get copyWith => _$DesktopAddressSubmittedCopyWithImpl<DesktopAddressSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopAddressSubmitted&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode => Object.hash(runtimeType,address);

@override
String toString() {
  return 'DesktopLinkEvent.addressSubmitted(address: $address)';
}


}

/// @nodoc
abstract mixin class $DesktopAddressSubmittedCopyWith<$Res> implements $DesktopLinkEventCopyWith<$Res> {
  factory $DesktopAddressSubmittedCopyWith(DesktopAddressSubmitted value, $Res Function(DesktopAddressSubmitted) _then) = _$DesktopAddressSubmittedCopyWithImpl;
@useResult
$Res call({
 String address
});




}
/// @nodoc
class _$DesktopAddressSubmittedCopyWithImpl<$Res>
    implements $DesktopAddressSubmittedCopyWith<$Res> {
  _$DesktopAddressSubmittedCopyWithImpl(this._self, this._then);

  final DesktopAddressSubmitted _self;
  final $Res Function(DesktopAddressSubmitted) _then;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(DesktopAddressSubmitted(
address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DesktopPairedPhoneSelected implements DesktopLinkEvent {
  const DesktopPairedPhoneSelected({required this.id});
  

 final  String id;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopPairedPhoneSelectedCopyWith<DesktopPairedPhoneSelected> get copyWith => _$DesktopPairedPhoneSelectedCopyWithImpl<DesktopPairedPhoneSelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopPairedPhoneSelected&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'DesktopLinkEvent.pairedPhoneSelected(id: $id)';
}


}

/// @nodoc
abstract mixin class $DesktopPairedPhoneSelectedCopyWith<$Res> implements $DesktopLinkEventCopyWith<$Res> {
  factory $DesktopPairedPhoneSelectedCopyWith(DesktopPairedPhoneSelected value, $Res Function(DesktopPairedPhoneSelected) _then) = _$DesktopPairedPhoneSelectedCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DesktopPairedPhoneSelectedCopyWithImpl<$Res>
    implements $DesktopPairedPhoneSelectedCopyWith<$Res> {
  _$DesktopPairedPhoneSelectedCopyWithImpl(this._self, this._then);

  final DesktopPairedPhoneSelected _self;
  final $Res Function(DesktopPairedPhoneSelected) _then;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DesktopPairedPhoneSelected(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DesktopCodeConfirmed implements DesktopLinkEvent {
  const DesktopCodeConfirmed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopCodeConfirmed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkEvent.codeConfirmed()';
}


}




/// @nodoc


class DesktopDisconnected implements DesktopLinkEvent {
  const DesktopDisconnected();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopDisconnected);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkEvent.disconnected()';
}


}




/// @nodoc


class DesktopPairAgainRequested implements DesktopLinkEvent {
  const DesktopPairAgainRequested();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopPairAgainRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkEvent.pairAgainRequested()';
}


}




/// @nodoc


class DesktopPhoneForgotten implements DesktopLinkEvent {
  const DesktopPhoneForgotten({required this.id});
  

 final  String id;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopPhoneForgottenCopyWith<DesktopPhoneForgotten> get copyWith => _$DesktopPhoneForgottenCopyWithImpl<DesktopPhoneForgotten>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopPhoneForgotten&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'DesktopLinkEvent.phoneForgotten(id: $id)';
}


}

/// @nodoc
abstract mixin class $DesktopPhoneForgottenCopyWith<$Res> implements $DesktopLinkEventCopyWith<$Res> {
  factory $DesktopPhoneForgottenCopyWith(DesktopPhoneForgotten value, $Res Function(DesktopPhoneForgotten) _then) = _$DesktopPhoneForgottenCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DesktopPhoneForgottenCopyWithImpl<$Res>
    implements $DesktopPhoneForgottenCopyWith<$Res> {
  _$DesktopPhoneForgottenCopyWithImpl(this._self, this._then);

  final DesktopPhoneForgotten _self;
  final $Res Function(DesktopPhoneForgotten) _then;

/// Create a copy of DesktopLinkEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DesktopPhoneForgotten(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DesktopLinkState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkState()';
}


}

/// @nodoc
class $DesktopLinkStateCopyWith<$Res>  {
$DesktopLinkStateCopyWith(DesktopLinkState _, $Res Function(DesktopLinkState) __);
}


/// Adds pattern-matching-related methods to [DesktopLinkState].
extension DesktopLinkStatePatterns on DesktopLinkState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DesktopLinkInitial value)?  initial,TResult Function( DesktopLinkLoading value)?  loading,TResult Function( DesktopLinkSuccess value)?  success,TResult Function( DesktopLinkError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DesktopLinkInitial() when initial != null:
return initial(_that);case DesktopLinkLoading() when loading != null:
return loading(_that);case DesktopLinkSuccess() when success != null:
return success(_that);case DesktopLinkError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DesktopLinkInitial value)  initial,required TResult Function( DesktopLinkLoading value)  loading,required TResult Function( DesktopLinkSuccess value)  success,required TResult Function( DesktopLinkError value)  error,}){
final _that = this;
switch (_that) {
case DesktopLinkInitial():
return initial(_that);case DesktopLinkLoading():
return loading(_that);case DesktopLinkSuccess():
return success(_that);case DesktopLinkError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DesktopLinkInitial value)?  initial,TResult? Function( DesktopLinkLoading value)?  loading,TResult? Function( DesktopLinkSuccess value)?  success,TResult? Function( DesktopLinkError value)?  error,}){
final _that = this;
switch (_that) {
case DesktopLinkInitial() when initial != null:
return initial(_that);case DesktopLinkLoading() when loading != null:
return loading(_that);case DesktopLinkSuccess() when success != null:
return success(_that);case DesktopLinkError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( DesktopLinkStatusModel status)?  success,TResult Function( String error)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DesktopLinkInitial() when initial != null:
return initial();case DesktopLinkLoading() when loading != null:
return loading();case DesktopLinkSuccess() when success != null:
return success(_that.status);case DesktopLinkError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( DesktopLinkStatusModel status)  success,required TResult Function( String error)  error,}) {final _that = this;
switch (_that) {
case DesktopLinkInitial():
return initial();case DesktopLinkLoading():
return loading();case DesktopLinkSuccess():
return success(_that.status);case DesktopLinkError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( DesktopLinkStatusModel status)?  success,TResult? Function( String error)?  error,}) {final _that = this;
switch (_that) {
case DesktopLinkInitial() when initial != null:
return initial();case DesktopLinkLoading() when loading != null:
return loading();case DesktopLinkSuccess() when success != null:
return success(_that.status);case DesktopLinkError() when error != null:
return error(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class DesktopLinkInitial implements DesktopLinkState {
  const DesktopLinkInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkState.initial()';
}


}




/// @nodoc


class DesktopLinkLoading implements DesktopLinkState {
  const DesktopLinkLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DesktopLinkState.loading()';
}


}




/// @nodoc


class DesktopLinkSuccess implements DesktopLinkState {
  const DesktopLinkSuccess({required this.status});
  

 final  DesktopLinkStatusModel status;

/// Create a copy of DesktopLinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopLinkSuccessCopyWith<DesktopLinkSuccess> get copyWith => _$DesktopLinkSuccessCopyWithImpl<DesktopLinkSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkSuccess&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,status);

@override
String toString() {
  return 'DesktopLinkState.success(status: $status)';
}


}

/// @nodoc
abstract mixin class $DesktopLinkSuccessCopyWith<$Res> implements $DesktopLinkStateCopyWith<$Res> {
  factory $DesktopLinkSuccessCopyWith(DesktopLinkSuccess value, $Res Function(DesktopLinkSuccess) _then) = _$DesktopLinkSuccessCopyWithImpl;
@useResult
$Res call({
 DesktopLinkStatusModel status
});


$DesktopLinkStatusModelCopyWith<$Res> get status;

}
/// @nodoc
class _$DesktopLinkSuccessCopyWithImpl<$Res>
    implements $DesktopLinkSuccessCopyWith<$Res> {
  _$DesktopLinkSuccessCopyWithImpl(this._self, this._then);

  final DesktopLinkSuccess _self;
  final $Res Function(DesktopLinkSuccess) _then;

/// Create a copy of DesktopLinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = null,}) {
  return _then(DesktopLinkSuccess(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DesktopLinkStatusModel,
  ));
}

/// Create a copy of DesktopLinkState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DesktopLinkStatusModelCopyWith<$Res> get status {
  
  return $DesktopLinkStatusModelCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

/// @nodoc


class DesktopLinkError implements DesktopLinkState {
  const DesktopLinkError({required this.error});
  

 final  String error;

/// Create a copy of DesktopLinkState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DesktopLinkErrorCopyWith<DesktopLinkError> get copyWith => _$DesktopLinkErrorCopyWithImpl<DesktopLinkError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DesktopLinkError&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'DesktopLinkState.error(error: $error)';
}


}

/// @nodoc
abstract mixin class $DesktopLinkErrorCopyWith<$Res> implements $DesktopLinkStateCopyWith<$Res> {
  factory $DesktopLinkErrorCopyWith(DesktopLinkError value, $Res Function(DesktopLinkError) _then) = _$DesktopLinkErrorCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$DesktopLinkErrorCopyWithImpl<$Res>
    implements $DesktopLinkErrorCopyWith<$Res> {
  _$DesktopLinkErrorCopyWithImpl(this._self, this._then);

  final DesktopLinkError _self;
  final $Res Function(DesktopLinkError) _then;

/// Create a copy of DesktopLinkState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(DesktopLinkError(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
