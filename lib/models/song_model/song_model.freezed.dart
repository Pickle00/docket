// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'song_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SongModel {

/// Goes up with every song, so late messages about an old one are noticed.
 int get id; String get title; String get artist; String get album; int get durationMs;@JsonKey(unknownEnumValue: MusicSource.spotify) MusicSource get source;
/// Create a copy of SongModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongModelCopyWith<SongModel> get copyWith => _$SongModelCopyWithImpl<SongModel>(this as SongModel, _$identity);

  /// Serializes this SongModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.album, album) || other.album == album)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,artist,album,durationMs,source);

@override
String toString() {
  return 'SongModel(id: $id, title: $title, artist: $artist, album: $album, durationMs: $durationMs, source: $source)';
}


}

/// @nodoc
abstract mixin class $SongModelCopyWith<$Res>  {
  factory $SongModelCopyWith(SongModel value, $Res Function(SongModel) _then) = _$SongModelCopyWithImpl;
@useResult
$Res call({
 int id, String title, String artist, String album, int durationMs,@JsonKey(unknownEnumValue: MusicSource.spotify) MusicSource source
});




}
/// @nodoc
class _$SongModelCopyWithImpl<$Res>
    implements $SongModelCopyWith<$Res> {
  _$SongModelCopyWithImpl(this._self, this._then);

  final SongModel _self;
  final $Res Function(SongModel) _then;

/// Create a copy of SongModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? artist = null,Object? album = null,Object? durationMs = null,Object? source = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: null == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String,album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as String,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MusicSource,
  ));
}

}


/// Adds pattern-matching-related methods to [SongModel].
extension SongModelPatterns on SongModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SongModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SongModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SongModel value)  $default,){
final _that = this;
switch (_that) {
case _SongModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SongModel value)?  $default,){
final _that = this;
switch (_that) {
case _SongModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String artist,  String album,  int durationMs, @JsonKey(unknownEnumValue: MusicSource.spotify)  MusicSource source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SongModel() when $default != null:
return $default(_that.id,_that.title,_that.artist,_that.album,_that.durationMs,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String artist,  String album,  int durationMs, @JsonKey(unknownEnumValue: MusicSource.spotify)  MusicSource source)  $default,) {final _that = this;
switch (_that) {
case _SongModel():
return $default(_that.id,_that.title,_that.artist,_that.album,_that.durationMs,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String artist,  String album,  int durationMs, @JsonKey(unknownEnumValue: MusicSource.spotify)  MusicSource source)?  $default,) {final _that = this;
switch (_that) {
case _SongModel() when $default != null:
return $default(_that.id,_that.title,_that.artist,_that.album,_that.durationMs,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SongModel implements SongModel {
  const _SongModel({required this.id, required this.title, required this.artist, required this.album, required this.durationMs, @JsonKey(unknownEnumValue: MusicSource.spotify) required this.source});
  factory _SongModel.fromJson(Map<String, dynamic> json) => _$SongModelFromJson(json);

/// Goes up with every song, so late messages about an old one are noticed.
@override final  int id;
@override final  String title;
@override final  String artist;
@override final  String album;
@override final  int durationMs;
@override@JsonKey(unknownEnumValue: MusicSource.spotify) final  MusicSource source;

/// Create a copy of SongModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SongModelCopyWith<_SongModel> get copyWith => __$SongModelCopyWithImpl<_SongModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SongModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SongModel&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.album, album) || other.album == album)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,artist,album,durationMs,source);

@override
String toString() {
  return 'SongModel(id: $id, title: $title, artist: $artist, album: $album, durationMs: $durationMs, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SongModelCopyWith<$Res> implements $SongModelCopyWith<$Res> {
  factory _$SongModelCopyWith(_SongModel value, $Res Function(_SongModel) _then) = __$SongModelCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String artist, String album, int durationMs,@JsonKey(unknownEnumValue: MusicSource.spotify) MusicSource source
});




}
/// @nodoc
class __$SongModelCopyWithImpl<$Res>
    implements _$SongModelCopyWith<$Res> {
  __$SongModelCopyWithImpl(this._self, this._then);

  final _SongModel _self;
  final $Res Function(_SongModel) _then;

/// Create a copy of SongModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? artist = null,Object? album = null,Object? durationMs = null,Object? source = null,}) {
  return _then(_SongModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: null == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String,album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as String,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MusicSource,
  ));
}


}

/// @nodoc
mixin _$CoverModel {

 int get songId; Uint8List get jpeg; int get color;
/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverModelCopyWith<CoverModel> get copyWith => _$CoverModelCopyWithImpl<CoverModel>(this as CoverModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverModel&&(identical(other.songId, songId) || other.songId == songId)&&const DeepCollectionEquality().equals(other.jpeg, jpeg)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,songId,const DeepCollectionEquality().hash(jpeg),color);

@override
String toString() {
  return 'CoverModel(songId: $songId, jpeg: $jpeg, color: $color)';
}


}

/// @nodoc
abstract mixin class $CoverModelCopyWith<$Res>  {
  factory $CoverModelCopyWith(CoverModel value, $Res Function(CoverModel) _then) = _$CoverModelCopyWithImpl;
@useResult
$Res call({
 int songId, Uint8List jpeg, int color
});




}
/// @nodoc
class _$CoverModelCopyWithImpl<$Res>
    implements $CoverModelCopyWith<$Res> {
  _$CoverModelCopyWithImpl(this._self, this._then);

  final CoverModel _self;
  final $Res Function(CoverModel) _then;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? songId = null,Object? jpeg = null,Object? color = null,}) {
  return _then(_self.copyWith(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,jpeg: null == jpeg ? _self.jpeg : jpeg // ignore: cast_nullable_to_non_nullable
as Uint8List,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CoverModel].
extension CoverModelPatterns on CoverModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoverModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoverModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoverModel value)  $default,){
final _that = this;
switch (_that) {
case _CoverModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoverModel value)?  $default,){
final _that = this;
switch (_that) {
case _CoverModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int songId,  Uint8List jpeg,  int color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoverModel() when $default != null:
return $default(_that.songId,_that.jpeg,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int songId,  Uint8List jpeg,  int color)  $default,) {final _that = this;
switch (_that) {
case _CoverModel():
return $default(_that.songId,_that.jpeg,_that.color);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int songId,  Uint8List jpeg,  int color)?  $default,) {final _that = this;
switch (_that) {
case _CoverModel() when $default != null:
return $default(_that.songId,_that.jpeg,_that.color);case _:
  return null;

}
}

}

/// @nodoc


class _CoverModel implements CoverModel {
  const _CoverModel({required this.songId, required this.jpeg, required this.color});
  

@override final  int songId;
@override final  Uint8List jpeg;
@override final  int color;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverModelCopyWith<_CoverModel> get copyWith => __$CoverModelCopyWithImpl<_CoverModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoverModel&&(identical(other.songId, songId) || other.songId == songId)&&const DeepCollectionEquality().equals(other.jpeg, jpeg)&&(identical(other.color, color) || other.color == color));
}


@override
int get hashCode => Object.hash(runtimeType,songId,const DeepCollectionEquality().hash(jpeg),color);

@override
String toString() {
  return 'CoverModel(songId: $songId, jpeg: $jpeg, color: $color)';
}


}

/// @nodoc
abstract mixin class _$CoverModelCopyWith<$Res> implements $CoverModelCopyWith<$Res> {
  factory _$CoverModelCopyWith(_CoverModel value, $Res Function(_CoverModel) _then) = __$CoverModelCopyWithImpl;
@override @useResult
$Res call({
 int songId, Uint8List jpeg, int color
});




}
/// @nodoc
class __$CoverModelCopyWithImpl<$Res>
    implements _$CoverModelCopyWith<$Res> {
  __$CoverModelCopyWithImpl(this._self, this._then);

  final _CoverModel _self;
  final $Res Function(_CoverModel) _then;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? jpeg = null,Object? color = null,}) {
  return _then(_CoverModel(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,jpeg: null == jpeg ? _self.jpeg : jpeg // ignore: cast_nullable_to_non_nullable
as Uint8List,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$PlaybackModel {

 int get songId; int get positionMs; bool get playing;@JsonKey(includeFromJson: false, includeToJson: false) Duration get at;
/// Create a copy of PlaybackModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackModelCopyWith<PlaybackModel> get copyWith => _$PlaybackModelCopyWithImpl<PlaybackModel>(this as PlaybackModel, _$identity);

  /// Serializes this PlaybackModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackModel&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,songId,positionMs,playing,at);

@override
String toString() {
  return 'PlaybackModel(songId: $songId, positionMs: $positionMs, playing: $playing, at: $at)';
}


}

/// @nodoc
abstract mixin class $PlaybackModelCopyWith<$Res>  {
  factory $PlaybackModelCopyWith(PlaybackModel value, $Res Function(PlaybackModel) _then) = _$PlaybackModelCopyWithImpl;
@useResult
$Res call({
 int songId, int positionMs, bool playing,@JsonKey(includeFromJson: false, includeToJson: false) Duration at
});




}
/// @nodoc
class _$PlaybackModelCopyWithImpl<$Res>
    implements $PlaybackModelCopyWith<$Res> {
  _$PlaybackModelCopyWithImpl(this._self, this._then);

  final PlaybackModel _self;
  final $Res Function(PlaybackModel) _then;

/// Create a copy of PlaybackModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? songId = null,Object? positionMs = null,Object? playing = null,Object? at = null,}) {
  return _then(_self.copyWith(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [PlaybackModel].
extension PlaybackModelPatterns on PlaybackModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlaybackModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlaybackModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlaybackModel value)  $default,){
final _that = this;
switch (_that) {
case _PlaybackModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlaybackModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlaybackModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int songId,  int positionMs,  bool playing, @JsonKey(includeFromJson: false, includeToJson: false)  Duration at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlaybackModel() when $default != null:
return $default(_that.songId,_that.positionMs,_that.playing,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int songId,  int positionMs,  bool playing, @JsonKey(includeFromJson: false, includeToJson: false)  Duration at)  $default,) {final _that = this;
switch (_that) {
case _PlaybackModel():
return $default(_that.songId,_that.positionMs,_that.playing,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int songId,  int positionMs,  bool playing, @JsonKey(includeFromJson: false, includeToJson: false)  Duration at)?  $default,) {final _that = this;
switch (_that) {
case _PlaybackModel() when $default != null:
return $default(_that.songId,_that.positionMs,_that.playing,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlaybackModel implements PlaybackModel {
  const _PlaybackModel({required this.songId, required this.positionMs, required this.playing, @JsonKey(includeFromJson: false, includeToJson: false) this.at = Duration.zero});
  factory _PlaybackModel.fromJson(Map<String, dynamic> json) => _$PlaybackModelFromJson(json);

@override final  int songId;
@override final  int positionMs;
@override final  bool playing;
@override@JsonKey(includeFromJson: false, includeToJson: false) final  Duration at;

/// Create a copy of PlaybackModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlaybackModelCopyWith<_PlaybackModel> get copyWith => __$PlaybackModelCopyWithImpl<_PlaybackModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlaybackModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlaybackModel&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,songId,positionMs,playing,at);

@override
String toString() {
  return 'PlaybackModel(songId: $songId, positionMs: $positionMs, playing: $playing, at: $at)';
}


}

/// @nodoc
abstract mixin class _$PlaybackModelCopyWith<$Res> implements $PlaybackModelCopyWith<$Res> {
  factory _$PlaybackModelCopyWith(_PlaybackModel value, $Res Function(_PlaybackModel) _then) = __$PlaybackModelCopyWithImpl;
@override @useResult
$Res call({
 int songId, int positionMs, bool playing,@JsonKey(includeFromJson: false, includeToJson: false) Duration at
});




}
/// @nodoc
class __$PlaybackModelCopyWithImpl<$Res>
    implements _$PlaybackModelCopyWith<$Res> {
  __$PlaybackModelCopyWithImpl(this._self, this._then);

  final _PlaybackModel _self;
  final $Res Function(_PlaybackModel) _then;

/// Create a copy of PlaybackModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? positionMs = null,Object? playing = null,Object? at = null,}) {
  return _then(_PlaybackModel(
songId: null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

/// @nodoc
mixin _$PlayerModel {

 MusicSource get source; String get title; String get artist; String get album; int get durationMs; int get positionMs; bool get playing; Duration get at; Uint8List? get cover;
/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerModelCopyWith<PlayerModel> get copyWith => _$PlayerModelCopyWithImpl<PlayerModel>(this as PlayerModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerModel&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.album, album) || other.album == album)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.cover, cover));
}


@override
int get hashCode => Object.hash(runtimeType,source,title,artist,album,durationMs,positionMs,playing,at,const DeepCollectionEquality().hash(cover));

@override
String toString() {
  return 'PlayerModel(source: $source, title: $title, artist: $artist, album: $album, durationMs: $durationMs, positionMs: $positionMs, playing: $playing, at: $at, cover: $cover)';
}


}

/// @nodoc
abstract mixin class $PlayerModelCopyWith<$Res>  {
  factory $PlayerModelCopyWith(PlayerModel value, $Res Function(PlayerModel) _then) = _$PlayerModelCopyWithImpl;
@useResult
$Res call({
 MusicSource source, String title, String artist, String album, int durationMs, int positionMs, bool playing, Duration at, Uint8List? cover
});




}
/// @nodoc
class _$PlayerModelCopyWithImpl<$Res>
    implements $PlayerModelCopyWith<$Res> {
  _$PlayerModelCopyWithImpl(this._self, this._then);

  final PlayerModel _self;
  final $Res Function(PlayerModel) _then;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? title = null,Object? artist = null,Object? album = null,Object? durationMs = null,Object? positionMs = null,Object? playing = null,Object? at = null,Object? cover = freezed,}) {
  return _then(_self.copyWith(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MusicSource,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: null == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String,album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as String,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerModel].
extension PlayerModelPatterns on PlayerModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerModel value)  $default,){
final _that = this;
switch (_that) {
case _PlayerModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerModel value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MusicSource source,  String title,  String artist,  String album,  int durationMs,  int positionMs,  bool playing,  Duration at,  Uint8List? cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
return $default(_that.source,_that.title,_that.artist,_that.album,_that.durationMs,_that.positionMs,_that.playing,_that.at,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MusicSource source,  String title,  String artist,  String album,  int durationMs,  int positionMs,  bool playing,  Duration at,  Uint8List? cover)  $default,) {final _that = this;
switch (_that) {
case _PlayerModel():
return $default(_that.source,_that.title,_that.artist,_that.album,_that.durationMs,_that.positionMs,_that.playing,_that.at,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MusicSource source,  String title,  String artist,  String album,  int durationMs,  int positionMs,  bool playing,  Duration at,  Uint8List? cover)?  $default,) {final _that = this;
switch (_that) {
case _PlayerModel() when $default != null:
return $default(_that.source,_that.title,_that.artist,_that.album,_that.durationMs,_that.positionMs,_that.playing,_that.at,_that.cover);case _:
  return null;

}
}

}

/// @nodoc


class _PlayerModel implements PlayerModel {
  const _PlayerModel({required this.source, required this.title, required this.artist, required this.album, required this.durationMs, required this.positionMs, required this.playing, required this.at, this.cover});
  

@override final  MusicSource source;
@override final  String title;
@override final  String artist;
@override final  String album;
@override final  int durationMs;
@override final  int positionMs;
@override final  bool playing;
@override final  Duration at;
@override final  Uint8List? cover;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerModelCopyWith<_PlayerModel> get copyWith => __$PlayerModelCopyWithImpl<_PlayerModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerModel&&(identical(other.source, source) || other.source == source)&&(identical(other.title, title) || other.title == title)&&(identical(other.artist, artist) || other.artist == artist)&&(identical(other.album, album) || other.album == album)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.positionMs, positionMs) || other.positionMs == positionMs)&&(identical(other.playing, playing) || other.playing == playing)&&(identical(other.at, at) || other.at == at)&&const DeepCollectionEquality().equals(other.cover, cover));
}


@override
int get hashCode => Object.hash(runtimeType,source,title,artist,album,durationMs,positionMs,playing,at,const DeepCollectionEquality().hash(cover));

@override
String toString() {
  return 'PlayerModel(source: $source, title: $title, artist: $artist, album: $album, durationMs: $durationMs, positionMs: $positionMs, playing: $playing, at: $at, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$PlayerModelCopyWith<$Res> implements $PlayerModelCopyWith<$Res> {
  factory _$PlayerModelCopyWith(_PlayerModel value, $Res Function(_PlayerModel) _then) = __$PlayerModelCopyWithImpl;
@override @useResult
$Res call({
 MusicSource source, String title, String artist, String album, int durationMs, int positionMs, bool playing, Duration at, Uint8List? cover
});




}
/// @nodoc
class __$PlayerModelCopyWithImpl<$Res>
    implements _$PlayerModelCopyWith<$Res> {
  __$PlayerModelCopyWithImpl(this._self, this._then);

  final _PlayerModel _self;
  final $Res Function(_PlayerModel) _then;

/// Create a copy of PlayerModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? title = null,Object? artist = null,Object? album = null,Object? durationMs = null,Object? positionMs = null,Object? playing = null,Object? at = null,Object? cover = freezed,}) {
  return _then(_PlayerModel(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as MusicSource,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,artist: null == artist ? _self.artist : artist // ignore: cast_nullable_to_non_nullable
as String,album: null == album ? _self.album : album // ignore: cast_nullable_to_non_nullable
as String,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,positionMs: null == positionMs ? _self.positionMs : positionMs // ignore: cast_nullable_to_non_nullable
as int,playing: null == playing ? _self.playing : playing // ignore: cast_nullable_to_non_nullable
as bool,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as Uint8List?,
  ));
}


}

// dart format on
