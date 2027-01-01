import 'dart:async';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/utils/stream_utils.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/models/obs_settings_model/obs_settings_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/repositories/obs_repo/obs_repo.dart';
import 'package:docket/repositories/obs_settings_repo/obs_settings_repo.dart';

/// Turns OBS into what the phone shows, and carries out what the phone asks.
/// A command can only name a number that was sent to the phone.
class StreamService {
  StreamService({required ObsRepo obs, required ObsSettingsRepo settings})
    : _obs = obs,
      _settings = settings;

  final ObsRepo _obs;
  final ObsSettingsRepo _settings;
  final Map<String, int> _ids = {};
  ObsModel? _model;
  ObsSettingsModel? _chosen;

  /// Null while streaming is not set up.
  Stream<StreamModel?> watch() => Stream<StreamModel?>.multi((listener) {
    void publish() {
      final model = _model;
      final chosen = _chosen;
      if (model == null || chosen == null) return;
      listener.add(buildStream(model, chosen, _idOf));
    }

    final settings = _settings.watch().listen(
      (chosen) {
        _chosen = chosen;
        publish();
      },
      // Unreadable settings leave the phone without a stream page.
      onError: (Object _) {},
    );
    final obs = _obs.watch().listen((model) {
      _model = model;
      publish();
    });
    listener.onCancel = () async {
      await settings.cancel();
      await obs.cancel();
      _model = null;
    };
  }).distinct();

  Future<void> run(StreamCommand command) async {
    try {
      await _run(command);
    } on ObsRequestException {
      // The phone keeps showing how OBS really is.
    } on NetworkException {
      // The same once OBS is closed.
    }
  }

  Future<void> _run(StreamCommand command) async {
    final model = _model;
    if (model == null || model.phase != ObsPhase.ready) return;
    switch (command) {
      case SelectScene(:final id):
        final scene = model.scenes
            .where((scene) => _ids[scene.key] == id)
            .firstOrNull;
        if (scene != null) await _obs.selectScene(scene.name);
      case SetStreaming(:final on):
        if (on != model.live) await _obs.setStreaming(on: on);
      case SetRecording(:final on):
        if (on != model.recording) await _obs.setRecording(on: on);
      case SaveClip():
        if (model.clips) await _obs.saveClip();
      case SetSource(:final id, :final on):
        final source = _source(id);
        if (source == null) return;
        if (source.kind == ObsSourceKind.camera) {
          await _obs.setShown(source.name, shown: on);
        } else {
          await _obs.setMuted(source.name, muted: !on);
        }
      case SetStreamLevel(:final id, :final level):
        if (_source(id) case final source?) {
          await _obs.setLevel(source.name, level);
        }
      case SetStreamMuted(:final id, :final muted):
        if (_source(id) case final source?) {
          await _obs.setMuted(source.name, muted: muted);
        }
    }
  }

  ObsSourceModel? _source(int id) =>
      _model?.sources.where((source) => _ids[source.key] == id).firstOrNull;

  int _idOf(String key) => _ids.putIfAbsent(key, () => _ids.length + 1);
}
