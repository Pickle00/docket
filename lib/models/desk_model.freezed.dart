// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'desk_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeskModel {

/// While false, everything here is from before the connection was lost.
 bool get connected; SongModel? get song; CoverModel? get cover; PlaybackModel? get playback;/// Null while the PC is still looking for them.
 LyricsModel? get lyrics;/// Null without a connection, or when the PC has no sound output.
 VolumeModel? get volume;/// Null while streaming with OBS is not set up on the PC.
 StreamModel? get stream;/// The apps using the most, while the display asks for them.
 List<AppUsageModel> get apps;/// By the number of the app.
 Map<int, AppIconModel> get icons;/// The last minute of readings, newest last.
 List<ReadingModel> get history;
/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeskModelCopyWith<DeskModel> get copyWith => _$DeskModelCopyWithImpl<DeskModel>(this as DeskModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskModel&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.song, song) || other.song == song)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.playback, playback) || other.playback == playback)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&(identical(other.volume, volume) || other.volume == volume)&&(identical(other.stream, stream) || other.stream == stream)&&const DeepCollectionEquality().equals(other.apps, apps)&&const DeepCollectionEquality().equals(other.icons, icons)&&const DeepCollectionEquality().equals(other.history, history));
}


@override
int get hashCode => Object.hash(runtimeType,connected,song,cover,playback,lyrics,volume,stream,const DeepCollectionEquality().hash(apps),const DeepCollectionEquality().hash(icons),const DeepCollectionEquality().hash(history));

@override
String toString() {
  return 'DeskModel(connected: $connected, song: $song, cover: $cover, playback: $playback, lyrics: $lyrics, volume: $volume, stream: $stream, apps: $apps, icons: $icons, history: $history)';
}


}

/// @nodoc
abstract mixin class $DeskModelCopyWith<$Res>  {
  factory $DeskModelCopyWith(DeskModel value, $Res Function(DeskModel) _then) = _$DeskModelCopyWithImpl;
@useResult
$Res call({
 bool connected, SongModel? song, CoverModel? cover, PlaybackModel? playback, LyricsModel? lyrics, VolumeModel? volume, StreamModel? stream, List<AppUsageModel> apps, Map<int, AppIconModel> icons, List<ReadingModel> history
});


$SongModelCopyWith<$Res>? get song;$CoverModelCopyWith<$Res>? get cover;$PlaybackModelCopyWith<$Res>? get playback;$LyricsModelCopyWith<$Res>? get lyrics;$VolumeModelCopyWith<$Res>? get volume;$StreamModelCopyWith<$Res>? get stream;

}
/// @nodoc
class _$DeskModelCopyWithImpl<$Res>
    implements $DeskModelCopyWith<$Res> {
  _$DeskModelCopyWithImpl(this._self, this._then);

  final DeskModel _self;
  final $Res Function(DeskModel) _then;

/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? connected = null,Object? song = freezed,Object? cover = freezed,Object? playback = freezed,Object? lyrics = freezed,Object? volume = freezed,Object? stream = freezed,Object? apps = null,Object? icons = null,Object? history = null,}) {
  return _then(_self.copyWith(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,song: freezed == song ? _self.song : song // ignore: cast_nullable_to_non_nullable
as SongModel?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverModel?,playback: freezed == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as PlaybackModel?,lyrics: freezed == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as LyricsModel?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as VolumeModel?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as StreamModel?,apps: null == apps ? _self.apps : apps // ignore: cast_nullable_to_non_nullable
as List<AppUsageModel>,icons: null == icons ? _self.icons : icons // ignore: cast_nullable_to_non_nullable
as Map<int, AppIconModel>,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<ReadingModel>,
  ));
}
/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SongModelCopyWith<$Res>? get song {
    if (_self.song == null) {
    return null;
  }

  return $SongModelCopyWith<$Res>(_self.song!, (value) {
    return _then(_self.copyWith(song: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverModelCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverModelCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaybackModelCopyWith<$Res>? get playback {
    if (_self.playback == null) {
    return null;
  }

  return $PlaybackModelCopyWith<$Res>(_self.playback!, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricsModelCopyWith<$Res>? get lyrics {
    if (_self.lyrics == null) {
    return null;
  }

  return $LyricsModelCopyWith<$Res>(_self.lyrics!, (value) {
    return _then(_self.copyWith(lyrics: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeModelCopyWith<$Res>? get volume {
    if (_self.volume == null) {
    return null;
  }

  return $VolumeModelCopyWith<$Res>(_self.volume!, (value) {
    return _then(_self.copyWith(volume: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamModelCopyWith<$Res>? get stream {
    if (_self.stream == null) {
    return null;
  }

  return $StreamModelCopyWith<$Res>(_self.stream!, (value) {
    return _then(_self.copyWith(stream: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeskModel].
extension DeskModelPatterns on DeskModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeskModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeskModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeskModel value)  $default,){
final _that = this;
switch (_that) {
case _DeskModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeskModel value)?  $default,){
final _that = this;
switch (_that) {
case _DeskModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool connected,  SongModel? song,  CoverModel? cover,  PlaybackModel? playback,  LyricsModel? lyrics,  VolumeModel? volume,  StreamModel? stream,  List<AppUsageModel> apps,  Map<int, AppIconModel> icons,  List<ReadingModel> history)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeskModel() when $default != null:
return $default(_that.connected,_that.song,_that.cover,_that.playback,_that.lyrics,_that.volume,_that.stream,_that.apps,_that.icons,_that.history);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool connected,  SongModel? song,  CoverModel? cover,  PlaybackModel? playback,  LyricsModel? lyrics,  VolumeModel? volume,  StreamModel? stream,  List<AppUsageModel> apps,  Map<int, AppIconModel> icons,  List<ReadingModel> history)  $default,) {final _that = this;
switch (_that) {
case _DeskModel():
return $default(_that.connected,_that.song,_that.cover,_that.playback,_that.lyrics,_that.volume,_that.stream,_that.apps,_that.icons,_that.history);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool connected,  SongModel? song,  CoverModel? cover,  PlaybackModel? playback,  LyricsModel? lyrics,  VolumeModel? volume,  StreamModel? stream,  List<AppUsageModel> apps,  Map<int, AppIconModel> icons,  List<ReadingModel> history)?  $default,) {final _that = this;
switch (_that) {
case _DeskModel() when $default != null:
return $default(_that.connected,_that.song,_that.cover,_that.playback,_that.lyrics,_that.volume,_that.stream,_that.apps,_that.icons,_that.history);case _:
  return null;

}
}

}

/// @nodoc


class _DeskModel implements DeskModel {
  const _DeskModel({this.connected = true, this.song, this.cover, this.playback, this.lyrics, this.volume, this.stream, final  List<AppUsageModel> apps = const <AppUsageModel>[], final  Map<int, AppIconModel> icons = const <int, AppIconModel>{}, final  List<ReadingModel> history = const <ReadingModel>[]}): _apps = apps,_icons = icons,_history = history;
  

/// While false, everything here is from before the connection was lost.
@override@JsonKey() final  bool connected;
@override final  SongModel? song;
@override final  CoverModel? cover;
@override final  PlaybackModel? playback;
/// Null while the PC is still looking for them.
@override final  LyricsModel? lyrics;
/// Null without a connection, or when the PC has no sound output.
@override final  VolumeModel? volume;
/// Null while streaming with OBS is not set up on the PC.
@override final  StreamModel? stream;
/// The apps using the most, while the display asks for them.
 final  List<AppUsageModel> _apps;
/// The apps using the most, while the display asks for them.
@override@JsonKey() List<AppUsageModel> get apps {
  if (_apps is EqualUnmodifiableListView) return _apps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apps);
}

/// By the number of the app.
 final  Map<int, AppIconModel> _icons;
/// By the number of the app.
@override@JsonKey() Map<int, AppIconModel> get icons {
  if (_icons is EqualUnmodifiableMapView) return _icons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_icons);
}

/// The last minute of readings, newest last.
 final  List<ReadingModel> _history;
/// The last minute of readings, newest last.
@override@JsonKey() List<ReadingModel> get history {
  if (_history is EqualUnmodifiableListView) return _history;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_history);
}


/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeskModelCopyWith<_DeskModel> get copyWith => __$DeskModelCopyWithImpl<_DeskModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeskModel&&(identical(other.connected, connected) || other.connected == connected)&&(identical(other.song, song) || other.song == song)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.playback, playback) || other.playback == playback)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics)&&(identical(other.volume, volume) || other.volume == volume)&&(identical(other.stream, stream) || other.stream == stream)&&const DeepCollectionEquality().equals(other._apps, _apps)&&const DeepCollectionEquality().equals(other._icons, _icons)&&const DeepCollectionEquality().equals(other._history, _history));
}


@override
int get hashCode => Object.hash(runtimeType,connected,song,cover,playback,lyrics,volume,stream,const DeepCollectionEquality().hash(_apps),const DeepCollectionEquality().hash(_icons),const DeepCollectionEquality().hash(_history));

@override
String toString() {
  return 'DeskModel(connected: $connected, song: $song, cover: $cover, playback: $playback, lyrics: $lyrics, volume: $volume, stream: $stream, apps: $apps, icons: $icons, history: $history)';
}


}

/// @nodoc
abstract mixin class _$DeskModelCopyWith<$Res> implements $DeskModelCopyWith<$Res> {
  factory _$DeskModelCopyWith(_DeskModel value, $Res Function(_DeskModel) _then) = __$DeskModelCopyWithImpl;
@override @useResult
$Res call({
 bool connected, SongModel? song, CoverModel? cover, PlaybackModel? playback, LyricsModel? lyrics, VolumeModel? volume, StreamModel? stream, List<AppUsageModel> apps, Map<int, AppIconModel> icons, List<ReadingModel> history
});


@override $SongModelCopyWith<$Res>? get song;@override $CoverModelCopyWith<$Res>? get cover;@override $PlaybackModelCopyWith<$Res>? get playback;@override $LyricsModelCopyWith<$Res>? get lyrics;@override $VolumeModelCopyWith<$Res>? get volume;@override $StreamModelCopyWith<$Res>? get stream;

}
/// @nodoc
class __$DeskModelCopyWithImpl<$Res>
    implements _$DeskModelCopyWith<$Res> {
  __$DeskModelCopyWithImpl(this._self, this._then);

  final _DeskModel _self;
  final $Res Function(_DeskModel) _then;

/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? connected = null,Object? song = freezed,Object? cover = freezed,Object? playback = freezed,Object? lyrics = freezed,Object? volume = freezed,Object? stream = freezed,Object? apps = null,Object? icons = null,Object? history = null,}) {
  return _then(_DeskModel(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,song: freezed == song ? _self.song : song // ignore: cast_nullable_to_non_nullable
as SongModel?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverModel?,playback: freezed == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as PlaybackModel?,lyrics: freezed == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as LyricsModel?,volume: freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as VolumeModel?,stream: freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as StreamModel?,apps: null == apps ? _self._apps : apps // ignore: cast_nullable_to_non_nullable
as List<AppUsageModel>,icons: null == icons ? _self._icons : icons // ignore: cast_nullable_to_non_nullable
as Map<int, AppIconModel>,history: null == history ? _self._history : history // ignore: cast_nullable_to_non_nullable
as List<ReadingModel>,
  ));
}

/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SongModelCopyWith<$Res>? get song {
    if (_self.song == null) {
    return null;
  }

  return $SongModelCopyWith<$Res>(_self.song!, (value) {
    return _then(_self.copyWith(song: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverModelCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverModelCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaybackModelCopyWith<$Res>? get playback {
    if (_self.playback == null) {
    return null;
  }

  return $PlaybackModelCopyWith<$Res>(_self.playback!, (value) {
    return _then(_self.copyWith(playback: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricsModelCopyWith<$Res>? get lyrics {
    if (_self.lyrics == null) {
    return null;
  }

  return $LyricsModelCopyWith<$Res>(_self.lyrics!, (value) {
    return _then(_self.copyWith(lyrics: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeModelCopyWith<$Res>? get volume {
    if (_self.volume == null) {
    return null;
  }

  return $VolumeModelCopyWith<$Res>(_self.volume!, (value) {
    return _then(_self.copyWith(volume: value));
  });
}/// Create a copy of DeskModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamModelCopyWith<$Res>? get stream {
    if (_self.stream == null) {
    return null;
  }

  return $StreamModelCopyWith<$Res>(_self.stream!, (value) {
    return _then(_self.copyWith(stream: value));
  });
}
}

/// @nodoc
mixin _$ReadingModel {

 Duration get at; ResourcesModel get resources;
/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingModelCopyWith<ReadingModel> get copyWith => _$ReadingModelCopyWithImpl<ReadingModel>(this as ReadingModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingModel&&(identical(other.at, at) || other.at == at)&&(identical(other.resources, resources) || other.resources == resources));
}


@override
int get hashCode => Object.hash(runtimeType,at,resources);

@override
String toString() {
  return 'ReadingModel(at: $at, resources: $resources)';
}


}

/// @nodoc
abstract mixin class $ReadingModelCopyWith<$Res>  {
  factory $ReadingModelCopyWith(ReadingModel value, $Res Function(ReadingModel) _then) = _$ReadingModelCopyWithImpl;
@useResult
$Res call({
 Duration at, ResourcesModel resources
});


$ResourcesModelCopyWith<$Res> get resources;

}
/// @nodoc
class _$ReadingModelCopyWithImpl<$Res>
    implements $ReadingModelCopyWith<$Res> {
  _$ReadingModelCopyWithImpl(this._self, this._then);

  final ReadingModel _self;
  final $Res Function(ReadingModel) _then;

/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? at = null,Object? resources = null,}) {
  return _then(_self.copyWith(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as ResourcesModel,
  ));
}
/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResourcesModelCopyWith<$Res> get resources {
  
  return $ResourcesModelCopyWith<$Res>(_self.resources, (value) {
    return _then(_self.copyWith(resources: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingModel].
extension ReadingModelPatterns on ReadingModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingModel value)  $default,){
final _that = this;
switch (_that) {
case _ReadingModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingModel value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Duration at,  ResourcesModel resources)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingModel() when $default != null:
return $default(_that.at,_that.resources);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Duration at,  ResourcesModel resources)  $default,) {final _that = this;
switch (_that) {
case _ReadingModel():
return $default(_that.at,_that.resources);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Duration at,  ResourcesModel resources)?  $default,) {final _that = this;
switch (_that) {
case _ReadingModel() when $default != null:
return $default(_that.at,_that.resources);case _:
  return null;

}
}

}

/// @nodoc


class _ReadingModel implements ReadingModel {
  const _ReadingModel({required this.at, required this.resources});
  

@override final  Duration at;
@override final  ResourcesModel resources;

/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingModelCopyWith<_ReadingModel> get copyWith => __$ReadingModelCopyWithImpl<_ReadingModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingModel&&(identical(other.at, at) || other.at == at)&&(identical(other.resources, resources) || other.resources == resources));
}


@override
int get hashCode => Object.hash(runtimeType,at,resources);

@override
String toString() {
  return 'ReadingModel(at: $at, resources: $resources)';
}


}

/// @nodoc
abstract mixin class _$ReadingModelCopyWith<$Res> implements $ReadingModelCopyWith<$Res> {
  factory _$ReadingModelCopyWith(_ReadingModel value, $Res Function(_ReadingModel) _then) = __$ReadingModelCopyWithImpl;
@override @useResult
$Res call({
 Duration at, ResourcesModel resources
});


@override $ResourcesModelCopyWith<$Res> get resources;

}
/// @nodoc
class __$ReadingModelCopyWithImpl<$Res>
    implements _$ReadingModelCopyWith<$Res> {
  __$ReadingModelCopyWithImpl(this._self, this._then);

  final _ReadingModel _self;
  final $Res Function(_ReadingModel) _then;

/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? at = null,Object? resources = null,}) {
  return _then(_ReadingModel(
at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as Duration,resources: null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as ResourcesModel,
  ));
}

/// Create a copy of ReadingModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResourcesModelCopyWith<$Res> get resources {
  
  return $ResourcesModelCopyWith<$Res>(_self.resources, (value) {
    return _then(_self.copyWith(resources: value));
  });
}
}

/// @nodoc
mixin _$DeskUpdate {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeskUpdate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DeskUpdate()';
}


}

/// @nodoc
class $DeskUpdateCopyWith<$Res>  {
$DeskUpdateCopyWith(DeskUpdate _, $Res Function(DeskUpdate) __);
}


/// Adds pattern-matching-related methods to [DeskUpdate].
extension DeskUpdatePatterns on DeskUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SongUpdate value)?  song,TResult Function( CoverUpdate value)?  cover,TResult Function( PlaybackUpdate value)?  playback,TResult Function( LyricsUpdate value)?  lyrics,TResult Function( ResourcesUpdate value)?  resources,TResult Function( VolumeUpdate value)?  volume,TResult Function( AppsUpdate value)?  apps,TResult Function( AppIconUpdate value)?  appIcon,TResult Function( StreamUpdate value)?  stream,TResult Function( ConnectionUpdate value)?  connection,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SongUpdate() when song != null:
return song(_that);case CoverUpdate() when cover != null:
return cover(_that);case PlaybackUpdate() when playback != null:
return playback(_that);case LyricsUpdate() when lyrics != null:
return lyrics(_that);case ResourcesUpdate() when resources != null:
return resources(_that);case VolumeUpdate() when volume != null:
return volume(_that);case AppsUpdate() when apps != null:
return apps(_that);case AppIconUpdate() when appIcon != null:
return appIcon(_that);case StreamUpdate() when stream != null:
return stream(_that);case ConnectionUpdate() when connection != null:
return connection(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SongUpdate value)  song,required TResult Function( CoverUpdate value)  cover,required TResult Function( PlaybackUpdate value)  playback,required TResult Function( LyricsUpdate value)  lyrics,required TResult Function( ResourcesUpdate value)  resources,required TResult Function( VolumeUpdate value)  volume,required TResult Function( AppsUpdate value)  apps,required TResult Function( AppIconUpdate value)  appIcon,required TResult Function( StreamUpdate value)  stream,required TResult Function( ConnectionUpdate value)  connection,}){
final _that = this;
switch (_that) {
case SongUpdate():
return song(_that);case CoverUpdate():
return cover(_that);case PlaybackUpdate():
return playback(_that);case LyricsUpdate():
return lyrics(_that);case ResourcesUpdate():
return resources(_that);case VolumeUpdate():
return volume(_that);case AppsUpdate():
return apps(_that);case AppIconUpdate():
return appIcon(_that);case StreamUpdate():
return stream(_that);case ConnectionUpdate():
return connection(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SongUpdate value)?  song,TResult? Function( CoverUpdate value)?  cover,TResult? Function( PlaybackUpdate value)?  playback,TResult? Function( LyricsUpdate value)?  lyrics,TResult? Function( ResourcesUpdate value)?  resources,TResult? Function( VolumeUpdate value)?  volume,TResult? Function( AppsUpdate value)?  apps,TResult? Function( AppIconUpdate value)?  appIcon,TResult? Function( StreamUpdate value)?  stream,TResult? Function( ConnectionUpdate value)?  connection,}){
final _that = this;
switch (_that) {
case SongUpdate() when song != null:
return song(_that);case CoverUpdate() when cover != null:
return cover(_that);case PlaybackUpdate() when playback != null:
return playback(_that);case LyricsUpdate() when lyrics != null:
return lyrics(_that);case ResourcesUpdate() when resources != null:
return resources(_that);case VolumeUpdate() when volume != null:
return volume(_that);case AppsUpdate() when apps != null:
return apps(_that);case AppIconUpdate() when appIcon != null:
return appIcon(_that);case StreamUpdate() when stream != null:
return stream(_that);case ConnectionUpdate() when connection != null:
return connection(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( SongModel? song)?  song,TResult Function( int songId,  CoverModel? cover)?  cover,TResult Function( PlaybackModel playback)?  playback,TResult Function( int songId,  LyricsModel lyrics)?  lyrics,TResult Function( ResourcesModel resources)?  resources,TResult Function( VolumeModel? volume)?  volume,TResult Function( List<AppUsageModel> apps)?  apps,TResult Function( int app,  AppIconModel icon)?  appIcon,TResult Function( StreamModel? stream)?  stream,TResult Function( bool connected)?  connection,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SongUpdate() when song != null:
return song(_that.song);case CoverUpdate() when cover != null:
return cover(_that.songId,_that.cover);case PlaybackUpdate() when playback != null:
return playback(_that.playback);case LyricsUpdate() when lyrics != null:
return lyrics(_that.songId,_that.lyrics);case ResourcesUpdate() when resources != null:
return resources(_that.resources);case VolumeUpdate() when volume != null:
return volume(_that.volume);case AppsUpdate() when apps != null:
return apps(_that.apps);case AppIconUpdate() when appIcon != null:
return appIcon(_that.app,_that.icon);case StreamUpdate() when stream != null:
return stream(_that.stream);case ConnectionUpdate() when connection != null:
return connection(_that.connected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( SongModel? song)  song,required TResult Function( int songId,  CoverModel? cover)  cover,required TResult Function( PlaybackModel playback)  playback,required TResult Function( int songId,  LyricsModel lyrics)  lyrics,required TResult Function( ResourcesModel resources)  resources,required TResult Function( VolumeModel? volume)  volume,required TResult Function( List<AppUsageModel> apps)  apps,required TResult Function( int app,  AppIconModel icon)  appIcon,required TResult Function( StreamModel? stream)  stream,required TResult Function( bool connected)  connection,}) {final _that = this;
switch (_that) {
case SongUpdate():
return song(_that.song);case CoverUpdate():
return cover(_that.songId,_that.cover);case PlaybackUpdate():
return playback(_that.playback);case LyricsUpdate():
return lyrics(_that.songId,_that.lyrics);case ResourcesUpdate():
return resources(_that.resources);case VolumeUpdate():
return volume(_that.volume);case AppsUpdate():
return apps(_that.apps);case AppIconUpdate():
return appIcon(_that.app,_that.icon);case StreamUpdate():
return stream(_that.stream);case ConnectionUpdate():
return connection(_that.connected);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( SongModel? song)?  song,TResult? Function( int songId,  CoverModel? cover)?  cover,TResult? Function( PlaybackModel playback)?  playback,TResult? Function( int songId,  LyricsModel lyrics)?  lyrics,TResult? Function( ResourcesModel resources)?  resources,TResult? Function( VolumeModel? volume)?  volume,TResult? Function( List<AppUsageModel> apps)?  apps,TResult? Function( int app,  AppIconModel icon)?  appIcon,TResult? Function( StreamModel? stream)?  stream,TResult? Function( bool connected)?  connection,}) {final _that = this;
switch (_that) {
case SongUpdate() when song != null:
return song(_that.song);case CoverUpdate() when cover != null:
return cover(_that.songId,_that.cover);case PlaybackUpdate() when playback != null:
return playback(_that.playback);case LyricsUpdate() when lyrics != null:
return lyrics(_that.songId,_that.lyrics);case ResourcesUpdate() when resources != null:
return resources(_that.resources);case VolumeUpdate() when volume != null:
return volume(_that.volume);case AppsUpdate() when apps != null:
return apps(_that.apps);case AppIconUpdate() when appIcon != null:
return appIcon(_that.app,_that.icon);case StreamUpdate() when stream != null:
return stream(_that.stream);case ConnectionUpdate() when connection != null:
return connection(_that.connected);case _:
  return null;

}
}

}

/// @nodoc


class SongUpdate implements DeskUpdate {
  const SongUpdate(this.song);
  

 final  SongModel? song;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SongUpdateCopyWith<SongUpdate> get copyWith => _$SongUpdateCopyWithImpl<SongUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SongUpdate&&(identical(other.song, song) || other.song == song));
}


@override
int get hashCode => Object.hash(runtimeType,song);

@override
String toString() {
  return 'DeskUpdate.song(song: $song)';
}


}

/// @nodoc
abstract mixin class $SongUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $SongUpdateCopyWith(SongUpdate value, $Res Function(SongUpdate) _then) = _$SongUpdateCopyWithImpl;
@useResult
$Res call({
 SongModel? song
});


$SongModelCopyWith<$Res>? get song;

}
/// @nodoc
class _$SongUpdateCopyWithImpl<$Res>
    implements $SongUpdateCopyWith<$Res> {
  _$SongUpdateCopyWithImpl(this._self, this._then);

  final SongUpdate _self;
  final $Res Function(SongUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? song = freezed,}) {
  return _then(SongUpdate(
freezed == song ? _self.song : song // ignore: cast_nullable_to_non_nullable
as SongModel?,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SongModelCopyWith<$Res>? get song {
    if (_self.song == null) {
    return null;
  }

  return $SongModelCopyWith<$Res>(_self.song!, (value) {
    return _then(_self.copyWith(song: value));
  });
}
}

/// @nodoc


class CoverUpdate implements DeskUpdate {
  const CoverUpdate(this.songId, this.cover);
  

 final  int songId;
 final  CoverModel? cover;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverUpdateCopyWith<CoverUpdate> get copyWith => _$CoverUpdateCopyWithImpl<CoverUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverUpdate&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.cover, cover) || other.cover == cover));
}


@override
int get hashCode => Object.hash(runtimeType,songId,cover);

@override
String toString() {
  return 'DeskUpdate.cover(songId: $songId, cover: $cover)';
}


}

/// @nodoc
abstract mixin class $CoverUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $CoverUpdateCopyWith(CoverUpdate value, $Res Function(CoverUpdate) _then) = _$CoverUpdateCopyWithImpl;
@useResult
$Res call({
 int songId, CoverModel? cover
});


$CoverModelCopyWith<$Res>? get cover;

}
/// @nodoc
class _$CoverUpdateCopyWithImpl<$Res>
    implements $CoverUpdateCopyWith<$Res> {
  _$CoverUpdateCopyWithImpl(this._self, this._then);

  final CoverUpdate _self;
  final $Res Function(CoverUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? cover = freezed,}) {
  return _then(CoverUpdate(
null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverModel?,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverModelCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverModelCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}

/// @nodoc


class PlaybackUpdate implements DeskUpdate {
  const PlaybackUpdate(this.playback);
  

 final  PlaybackModel playback;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlaybackUpdateCopyWith<PlaybackUpdate> get copyWith => _$PlaybackUpdateCopyWithImpl<PlaybackUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlaybackUpdate&&(identical(other.playback, playback) || other.playback == playback));
}


@override
int get hashCode => Object.hash(runtimeType,playback);

@override
String toString() {
  return 'DeskUpdate.playback(playback: $playback)';
}


}

/// @nodoc
abstract mixin class $PlaybackUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $PlaybackUpdateCopyWith(PlaybackUpdate value, $Res Function(PlaybackUpdate) _then) = _$PlaybackUpdateCopyWithImpl;
@useResult
$Res call({
 PlaybackModel playback
});


$PlaybackModelCopyWith<$Res> get playback;

}
/// @nodoc
class _$PlaybackUpdateCopyWithImpl<$Res>
    implements $PlaybackUpdateCopyWith<$Res> {
  _$PlaybackUpdateCopyWithImpl(this._self, this._then);

  final PlaybackUpdate _self;
  final $Res Function(PlaybackUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? playback = null,}) {
  return _then(PlaybackUpdate(
null == playback ? _self.playback : playback // ignore: cast_nullable_to_non_nullable
as PlaybackModel,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlaybackModelCopyWith<$Res> get playback {
  
  return $PlaybackModelCopyWith<$Res>(_self.playback, (value) {
    return _then(_self.copyWith(playback: value));
  });
}
}

/// @nodoc


class LyricsUpdate implements DeskUpdate {
  const LyricsUpdate(this.songId, this.lyrics);
  

 final  int songId;
 final  LyricsModel lyrics;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LyricsUpdateCopyWith<LyricsUpdate> get copyWith => _$LyricsUpdateCopyWithImpl<LyricsUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LyricsUpdate&&(identical(other.songId, songId) || other.songId == songId)&&(identical(other.lyrics, lyrics) || other.lyrics == lyrics));
}


@override
int get hashCode => Object.hash(runtimeType,songId,lyrics);

@override
String toString() {
  return 'DeskUpdate.lyrics(songId: $songId, lyrics: $lyrics)';
}


}

/// @nodoc
abstract mixin class $LyricsUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $LyricsUpdateCopyWith(LyricsUpdate value, $Res Function(LyricsUpdate) _then) = _$LyricsUpdateCopyWithImpl;
@useResult
$Res call({
 int songId, LyricsModel lyrics
});


$LyricsModelCopyWith<$Res> get lyrics;

}
/// @nodoc
class _$LyricsUpdateCopyWithImpl<$Res>
    implements $LyricsUpdateCopyWith<$Res> {
  _$LyricsUpdateCopyWithImpl(this._self, this._then);

  final LyricsUpdate _self;
  final $Res Function(LyricsUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? songId = null,Object? lyrics = null,}) {
  return _then(LyricsUpdate(
null == songId ? _self.songId : songId // ignore: cast_nullable_to_non_nullable
as int,null == lyrics ? _self.lyrics : lyrics // ignore: cast_nullable_to_non_nullable
as LyricsModel,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LyricsModelCopyWith<$Res> get lyrics {
  
  return $LyricsModelCopyWith<$Res>(_self.lyrics, (value) {
    return _then(_self.copyWith(lyrics: value));
  });
}
}

/// @nodoc


class ResourcesUpdate implements DeskUpdate {
  const ResourcesUpdate(this.resources);
  

 final  ResourcesModel resources;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResourcesUpdateCopyWith<ResourcesUpdate> get copyWith => _$ResourcesUpdateCopyWithImpl<ResourcesUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResourcesUpdate&&(identical(other.resources, resources) || other.resources == resources));
}


@override
int get hashCode => Object.hash(runtimeType,resources);

@override
String toString() {
  return 'DeskUpdate.resources(resources: $resources)';
}


}

/// @nodoc
abstract mixin class $ResourcesUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $ResourcesUpdateCopyWith(ResourcesUpdate value, $Res Function(ResourcesUpdate) _then) = _$ResourcesUpdateCopyWithImpl;
@useResult
$Res call({
 ResourcesModel resources
});


$ResourcesModelCopyWith<$Res> get resources;

}
/// @nodoc
class _$ResourcesUpdateCopyWithImpl<$Res>
    implements $ResourcesUpdateCopyWith<$Res> {
  _$ResourcesUpdateCopyWithImpl(this._self, this._then);

  final ResourcesUpdate _self;
  final $Res Function(ResourcesUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? resources = null,}) {
  return _then(ResourcesUpdate(
null == resources ? _self.resources : resources // ignore: cast_nullable_to_non_nullable
as ResourcesModel,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResourcesModelCopyWith<$Res> get resources {
  
  return $ResourcesModelCopyWith<$Res>(_self.resources, (value) {
    return _then(_self.copyWith(resources: value));
  });
}
}

/// @nodoc


class VolumeUpdate implements DeskUpdate {
  const VolumeUpdate(this.volume);
  

 final  VolumeModel? volume;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VolumeUpdateCopyWith<VolumeUpdate> get copyWith => _$VolumeUpdateCopyWithImpl<VolumeUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VolumeUpdate&&(identical(other.volume, volume) || other.volume == volume));
}


@override
int get hashCode => Object.hash(runtimeType,volume);

@override
String toString() {
  return 'DeskUpdate.volume(volume: $volume)';
}


}

/// @nodoc
abstract mixin class $VolumeUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $VolumeUpdateCopyWith(VolumeUpdate value, $Res Function(VolumeUpdate) _then) = _$VolumeUpdateCopyWithImpl;
@useResult
$Res call({
 VolumeModel? volume
});


$VolumeModelCopyWith<$Res>? get volume;

}
/// @nodoc
class _$VolumeUpdateCopyWithImpl<$Res>
    implements $VolumeUpdateCopyWith<$Res> {
  _$VolumeUpdateCopyWithImpl(this._self, this._then);

  final VolumeUpdate _self;
  final $Res Function(VolumeUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? volume = freezed,}) {
  return _then(VolumeUpdate(
freezed == volume ? _self.volume : volume // ignore: cast_nullable_to_non_nullable
as VolumeModel?,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VolumeModelCopyWith<$Res>? get volume {
    if (_self.volume == null) {
    return null;
  }

  return $VolumeModelCopyWith<$Res>(_self.volume!, (value) {
    return _then(_self.copyWith(volume: value));
  });
}
}

/// @nodoc


class AppsUpdate implements DeskUpdate {
  const AppsUpdate(final  List<AppUsageModel> apps): _apps = apps;
  

 final  List<AppUsageModel> _apps;
 List<AppUsageModel> get apps {
  if (_apps is EqualUnmodifiableListView) return _apps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_apps);
}


/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppsUpdateCopyWith<AppsUpdate> get copyWith => _$AppsUpdateCopyWithImpl<AppsUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppsUpdate&&const DeepCollectionEquality().equals(other._apps, _apps));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_apps));

@override
String toString() {
  return 'DeskUpdate.apps(apps: $apps)';
}


}

/// @nodoc
abstract mixin class $AppsUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $AppsUpdateCopyWith(AppsUpdate value, $Res Function(AppsUpdate) _then) = _$AppsUpdateCopyWithImpl;
@useResult
$Res call({
 List<AppUsageModel> apps
});




}
/// @nodoc
class _$AppsUpdateCopyWithImpl<$Res>
    implements $AppsUpdateCopyWith<$Res> {
  _$AppsUpdateCopyWithImpl(this._self, this._then);

  final AppsUpdate _self;
  final $Res Function(AppsUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? apps = null,}) {
  return _then(AppsUpdate(
null == apps ? _self._apps : apps // ignore: cast_nullable_to_non_nullable
as List<AppUsageModel>,
  ));
}


}

/// @nodoc


class AppIconUpdate implements DeskUpdate {
  const AppIconUpdate(this.app, this.icon);
  

 final  int app;
 final  AppIconModel icon;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppIconUpdateCopyWith<AppIconUpdate> get copyWith => _$AppIconUpdateCopyWithImpl<AppIconUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppIconUpdate&&(identical(other.app, app) || other.app == app)&&(identical(other.icon, icon) || other.icon == icon));
}


@override
int get hashCode => Object.hash(runtimeType,app,icon);

@override
String toString() {
  return 'DeskUpdate.appIcon(app: $app, icon: $icon)';
}


}

/// @nodoc
abstract mixin class $AppIconUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $AppIconUpdateCopyWith(AppIconUpdate value, $Res Function(AppIconUpdate) _then) = _$AppIconUpdateCopyWithImpl;
@useResult
$Res call({
 int app, AppIconModel icon
});


$AppIconModelCopyWith<$Res> get icon;

}
/// @nodoc
class _$AppIconUpdateCopyWithImpl<$Res>
    implements $AppIconUpdateCopyWith<$Res> {
  _$AppIconUpdateCopyWithImpl(this._self, this._then);

  final AppIconUpdate _self;
  final $Res Function(AppIconUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? app = null,Object? icon = null,}) {
  return _then(AppIconUpdate(
null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as int,null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as AppIconModel,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppIconModelCopyWith<$Res> get icon {
  
  return $AppIconModelCopyWith<$Res>(_self.icon, (value) {
    return _then(_self.copyWith(icon: value));
  });
}
}

/// @nodoc


class StreamUpdate implements DeskUpdate {
  const StreamUpdate(this.stream);
  

 final  StreamModel? stream;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StreamUpdateCopyWith<StreamUpdate> get copyWith => _$StreamUpdateCopyWithImpl<StreamUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StreamUpdate&&(identical(other.stream, stream) || other.stream == stream));
}


@override
int get hashCode => Object.hash(runtimeType,stream);

@override
String toString() {
  return 'DeskUpdate.stream(stream: $stream)';
}


}

/// @nodoc
abstract mixin class $StreamUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $StreamUpdateCopyWith(StreamUpdate value, $Res Function(StreamUpdate) _then) = _$StreamUpdateCopyWithImpl;
@useResult
$Res call({
 StreamModel? stream
});


$StreamModelCopyWith<$Res>? get stream;

}
/// @nodoc
class _$StreamUpdateCopyWithImpl<$Res>
    implements $StreamUpdateCopyWith<$Res> {
  _$StreamUpdateCopyWithImpl(this._self, this._then);

  final StreamUpdate _self;
  final $Res Function(StreamUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stream = freezed,}) {
  return _then(StreamUpdate(
freezed == stream ? _self.stream : stream // ignore: cast_nullable_to_non_nullable
as StreamModel?,
  ));
}

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StreamModelCopyWith<$Res>? get stream {
    if (_self.stream == null) {
    return null;
  }

  return $StreamModelCopyWith<$Res>(_self.stream!, (value) {
    return _then(_self.copyWith(stream: value));
  });
}
}

/// @nodoc


class ConnectionUpdate implements DeskUpdate {
  const ConnectionUpdate({required this.connected});
  

 final  bool connected;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionUpdateCopyWith<ConnectionUpdate> get copyWith => _$ConnectionUpdateCopyWithImpl<ConnectionUpdate>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectionUpdate&&(identical(other.connected, connected) || other.connected == connected));
}


@override
int get hashCode => Object.hash(runtimeType,connected);

@override
String toString() {
  return 'DeskUpdate.connection(connected: $connected)';
}


}

/// @nodoc
abstract mixin class $ConnectionUpdateCopyWith<$Res> implements $DeskUpdateCopyWith<$Res> {
  factory $ConnectionUpdateCopyWith(ConnectionUpdate value, $Res Function(ConnectionUpdate) _then) = _$ConnectionUpdateCopyWithImpl;
@useResult
$Res call({
 bool connected
});




}
/// @nodoc
class _$ConnectionUpdateCopyWithImpl<$Res>
    implements $ConnectionUpdateCopyWith<$Res> {
  _$ConnectionUpdateCopyWithImpl(this._self, this._then);

  final ConnectionUpdate _self;
  final $Res Function(ConnectionUpdate) _then;

/// Create a copy of DeskUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? connected = null,}) {
  return _then(ConnectionUpdate(
connected: null == connected ? _self.connected : connected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
