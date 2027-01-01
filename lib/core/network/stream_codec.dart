import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';

Map<String, dynamic> encodeStreamCommand(StreamCommand command) =>
    switch (command) {
      SelectScene(:final id) => {'action': LinkAction.streamScene, 'id': id},
      SetStreaming(:final on) => {'action': LinkAction.streaming, 'on': on},
      SetRecording(:final on) => {'action': LinkAction.recording, 'on': on},
      SaveClip() => {'action': LinkAction.saveClip},
      SetSource(:final id, :final on) => {
        'action': LinkAction.streamSource,
        'id': id,
        'on': on,
      },
      SetStreamLevel(:final id, :final level) => {
        'action': LinkAction.streamLevel,
        'id': id,
        'level': level,
      },
      SetStreamMuted(:final id, :final muted) => {
        'action': LinkAction.streamMuted,
        'id': id,
        'muted': muted,
      },
    };

/// What a `command` asks of OBS, or null when it asks nothing of it.
StreamCommand? decodeStreamCommand(Map<String, dynamic> data) => switch (data) {
  {'action': LinkAction.streamScene, 'id': final int id} => StreamCommand.scene(
    id,
  ),
  {'action': LinkAction.streaming, 'on': final bool on} =>
    StreamCommand.streaming(on: on),
  {'action': LinkAction.recording, 'on': final bool on} =>
    StreamCommand.recording(on: on),
  {'action': LinkAction.saveClip} => const StreamCommand.clip(),
  {
    'action': LinkAction.streamSource,
    'id': final int id,
    'on': final bool on,
  } =>
    StreamCommand.source(id, on: on),
  {
    'action': LinkAction.streamLevel,
    'id': final int id,
    'level': final int level,
  }
      when level >= 0 && level <= 100 =>
    StreamCommand.level(id, level),
  {
    'action': LinkAction.streamMuted,
    'id': final int id,
    'muted': final bool muted,
  } =>
    StreamCommand.muted(id, muted: muted),
  _ => null,
};

/// The stream as received, with its texts, lists and numbers held to limits.
StreamModel decodeStream(
  Map<String, dynamic> json, {
  required String Function(String text) clip,
  required int maxSounds,
}) {
  final stream = StreamModel.fromJson(json);
  VolumeChannelModel checked(VolumeChannelModel channel) => channel.copyWith(
    name: clip(channel.name),
    level: channel.level.clamp(0, 100),
  );
  final microphone = stream.microphone;
  return stream.copyWith(
    liveMs: stream.liveMs < 0 ? 0 : stream.liveMs,
    recordingMs: stream.recordingMs < 0 ? 0 : stream.recordingMs,
    scenes: [
      for (final scene in stream.scenes.take(maxScenes))
        scene.copyWith(name: clip(scene.name), color: scene.color & 0xFFFFFF),
    ],
    sources: [
      for (final source in stream.sources.take(maxSources))
        source.copyWith(
          name: clip(source.name),
          color: source.color & 0xFFFFFF,
        ),
    ],
    microphone: microphone == null ? null : checked(microphone),
    audio: [for (final input in stream.audio.take(maxSounds)) checked(input)],
  );
}
