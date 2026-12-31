import 'dart:typed_data';

import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/desk_model.dart';
import 'package:docket/models/link_message_model.dart';
import 'package:docket/models/lyrics_model.dart';
import 'package:docket/models/resources_model.dart';
import 'package:docket/models/song_model.dart';
import 'package:docket/models/volume_model.dart';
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

/// The mixer's ids are small numbers, as Windows counts them.
bool _isChannel(int channel) => channel >= 0 && channel <= 0x7FFFFFFF;

/// Reads those messages back, trusting nothing about them.
class DeskDecoder {
  static const int _maxText = 300;
  static const int _maxLines = 1000;
  static const int _maxListed = 8;
  static const int _maxVolumeApps = 32;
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
    return VolumeModel(
      master: checked(volume.master),
      apps: [for (final app in volume.apps.take(_maxVolumeApps)) checked(app)],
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
