import 'dart:convert';
import 'dart:typed_data';

import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/core/network/stream_codec.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:image/image.dart';

/// Turns news for the display into messages on the link.
({String type, Map<String, dynamic> data, Uint8List? image})? encodeDeskUpdate(
  DeskUpdate update,
) => switch (update) {
  SongUpdate(:final song) => (
    type: LinkMessageType.song,
    data: {'song': song?.toJson()},
    image: null,
  ),
  CoverUpdate(:final songId, :final cover) => (
    type: LinkMessageType.cover,
    data: {'songId': songId, 'color': cover?.color},
    image: cover?.jpeg,
  ),
  PlaybackUpdate(:final playback) => (
    type: LinkMessageType.position,
    data: playback.toJson(),
    image: null,
  ),
  LyricsUpdate(:final songId, :final lyrics) => (
    type: LinkMessageType.lyrics,
    data: {'songId': songId, 'lyrics': lyrics.toJson()},
    image: null,
  ),
  ResourcesUpdate(:final resources) => (
    type: LinkMessageType.resources,
    data: resources.toJson(),
    image: null,
  ),
  VolumeUpdate(:final volume) => (
    type: LinkMessageType.volume,
    data: {'volume': volume?.toJson()},
    image: null,
  ),
  AppsUpdate(:final apps) => (
    type: LinkMessageType.apps,
    data: {
      'apps': [for (final app in apps) app.toJson()],
    },
    image: null,
  ),
  AppIconUpdate(:final app, :final icon) => (
    type: LinkMessageType.appIcon,
    data: {'app': app, 'color': icon.color, 'png': base64Encode(icon.png)},
    image: null,
  ),
  StreamUpdate(:final stream) => (
    type: LinkMessageType.stream,
    data: {'stream': stream?.toJson()},
    image: null,
  ),
  ConnectionUpdate() => null,
};

/// The mixer change a `command` asks for, or null when it asks for none.
({int channel, int? level, bool? muted})? decodeVolumeCommand(
  Map<String, dynamic> data,
) => switch (data) {
  {
    'action': LinkAction.setLevel,
    'channel': final int channel,
    'level': final int level,
  }
      when _isChannel(channel) && level >= 0 && level <= 100 =>
    (channel: channel, level: level, muted: null),
  {
    'action': LinkAction.setMuted,
    'channel': final int channel,
    'muted': final bool muted,
  }
      when _isChannel(channel) =>
    (channel: channel, level: null, muted: muted),
  _ => null,
};

/// Whether a `command` starts or stops the list of apps, or null when it asks
/// for neither.
bool? decodeWatchApps(Map<String, dynamic> data) => switch (data) {
  {'action': LinkAction.watchApps, 'on': final bool on} => on,
  _ => null,
};

/// The mixer's ids are small numbers, as Windows counts them.
bool _isChannel(int channel) => channel >= 0 && channel <= 0x7FFFFFFF;

/// Reads those messages back, trusting nothing about them.
class DeskDecoder {
  static const int _maxText = 300;
  static const int _maxLines = 1000;
  static const int _maxListed = 8;
  static const int _maxVolumeApps = 32;
  static const int _maxUsageApps = 10;
  static const int _maxIconBytes = 128 * 1024;
  static const int _maxIconSide = 256;
  static const int _maxSongMs = 24 * 60 * 60 * 1000;
  static const int maxCoverSide = 600;

  /// The cover that was announced and whose picture comes next.
  ({int songId, int color})? _expected;

  /// Null for anything that does not make sense.
  DeskUpdate? decode(LinkMessageModel message) {
    try {
      return _decode(message.type, message.data);
    } catch (_) {
      // Whatever is wrong with it, bad data must not stop the display.
      return null;
    }
  }

  DeskUpdate? _decode(String type, Map<String, dynamic> data) {
    switch (type) {
      case LinkMessageType.song:
        final json = data['song'] as Map<String, dynamic>?;
        return DeskUpdate.song(json == null ? null : _song(json));
      case LinkMessageType.cover:
        final songId = data['songId'] as int;
        final color = data['color'] as int?;
        _expected = color == null
            ? null
            : (songId: songId, color: color & 0xFFFFFF);
        return color == null ? DeskUpdate.cover(songId, null) : null;
      case LinkMessageType.image:
        final expected = _expected;
        _expected = null;
        final bytes = data['bytes'];
        if (expected == null || bytes is! Uint8List || !_isCover(bytes)) {
          return null;
        }
        return DeskUpdate.cover(
          expected.songId,
          CoverModel(
            songId: expected.songId,
            jpeg: bytes,
            color: expected.color,
          ),
        );
      case LinkMessageType.position:
        final playback = PlaybackModel.fromJson(data);
        return DeskUpdate.playback(
          playback.copyWith(
            positionMs: playback.positionMs.clamp(0, _maxSongMs),
            at: appClock(),
          ),
        );
      case LinkMessageType.lyrics:
        return DeskUpdate.lyrics(
          data['songId'] as int,
          _lyrics(data['lyrics'] as Map<String, dynamic>),
        );
      case LinkMessageType.resources:
        return DeskUpdate.resources(_resources(data));
      case LinkMessageType.volume:
        final json = data['volume'] as Map<String, dynamic>?;
        return DeskUpdate.volume(json == null ? null : _volume(json));
      case LinkMessageType.apps:
        return DeskUpdate.apps(_apps(data['apps'] as List<dynamic>));
      case LinkMessageType.appIcon:
        return _icon(data);
      case LinkMessageType.stream:
        final json = data['stream'] as Map<String, dynamic>?;
        return DeskUpdate.stream(
          json == null
              ? null
              : decodeStream(json, clip: _clip, maxSounds: _maxVolumeApps),
        );
      default:
        return null;
    }
  }

  SongModel _song(Map<String, dynamic> json) {
    final song = SongModel.fromJson(json);
    return song.copyWith(
      title: _clip(song.title),
      artist: _clip(song.artist),
      album: _clip(song.album),
      durationMs: song.durationMs.clamp(0, _maxSongMs),
    );
  }

  LyricsModel _lyrics(Map<String, dynamic> json) {
    final lyrics = LyricsModel.fromJson(json);
    return lyrics.copyWith(
      lines: [
        for (final line in lyrics.lines.take(_maxLines))
          line.copyWith(text: _clip(line.text)),
      ],
    );
  }

  ResourcesModel _resources(Map<String, dynamic> json) {
    final readings = ResourcesModel.fromJson(json);
    return readings.copyWith(
      memory: readings.memory.copyWith(
        apps: [
          for (final app in readings.memory.apps.take(_maxListed))
            app.copyWith(name: _clip(app.name)),
        ],
      ),
      disk: readings.disk.copyWith(
        drives: [
          for (final drive in readings.disk.drives.take(_maxListed))
            drive.copyWith(name: _clip(drive.name)),
        ],
      ),
    );
  }

  VolumeModel _volume(Map<String, dynamic> json) {
    final volume = VolumeModel.fromJson(json);
    VolumeChannelModel checked(VolumeChannelModel channel) => channel.copyWith(
      name: _clip(channel.name),
      level: channel.level.clamp(0, 100),
    );
    final microphone = volume.microphone;
    return VolumeModel(
      master: checked(volume.master),
      microphone: microphone == null ? null : checked(microphone),
      apps: [for (final app in volume.apps.take(_maxVolumeApps)) checked(app)],
    );
  }

  List<AppUsageModel> _apps(List<dynamic> json) => [
    for (final entry in json.take(_maxUsageApps))
      _app(AppUsageModel.fromJson(entry as Map<String, dynamic>)),
  ];

  AppUsageModel _app(AppUsageModel app) => app.copyWith(
    name: _clip(app.name),
    cpu: app.cpu.clamp(0, 100).toDouble(),
    memoryGb: app.memoryGb < 0 ? 0 : app.memoryGb,
  );

  DeskUpdate? _icon(Map<String, dynamic> data) {
    final app = data['app'] as int;
    final color = data['color'] as int;
    final text = data['png'] as String;
    // Base64 is a third longer than what it holds.
    if (!_isChannel(app) || text.length > _maxIconBytes * 4 ~/ 3) return null;
    final png = base64Decode(text);
    final info = PngDecoder().startDecode(png);
    if (info == null ||
        info.width > _maxIconSide ||
        info.height > _maxIconSide) {
      return null;
    }
    return DeskUpdate.appIcon(
      app,
      AppIconModel(png: png, color: color & 0xFFFFFF),
    );
  }

  /// Checks the size in the file's header, before anything draws it.
  bool _isCover(Uint8List bytes) {
    if (bytes.length > LinkProtocol.maxImageBytes) return false;
    final info = JpegDecoder().startDecode(bytes);
    return info != null &&
        info.width <= maxCoverSide &&
        info.height <= maxCoverSide;
  }

  String _clip(String text) => text.runes.length <= _maxText
      ? text
      : String.fromCharCodes(text.runes.take(_maxText));
}
