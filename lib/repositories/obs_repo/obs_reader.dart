import 'dart:math';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/obs_client.dart';
import 'package:docket/models/obs_model/obs_model.dart';

/// Reads one connection to OBS into an [ObsModel].
class ObsReader {
  ObsReader(this._client);

  /// Shorter than this, the upload rate jumps around.
  static const int _rateMs = 900;
  static const String _cameraKind = 'dshow_input';
  static const String _microphoneKind = 'wasapi_input_capture';

  final ObsClient _client;
  final Stopwatch _rate = Stopwatch();
  int _bytes = 0;
  int? _kbps;

  /// Whether the scenes and sources have to be read again.
  bool stale = true;

  Future<ObsModel> read(ObsModel? before) async {
    final stream = await _client.request('GetStreamStatus');
    final record = await _client.request('GetRecordStatus');
    final clips = await _tryRequest('GetReplayBufferStatus');
    var lists = before;
    if (stale || before == null || before.phase != ObsPhase.ready) {
      // Cleared first, so that a change during the reading is not missed.
      stale = false;
      lists = await _readLists();
    }
    final live = stream['outputActive'] as bool;
    return lists!.copyWith(
      phase: ObsPhase.ready,
      live: live,
      liveMs: live ? (stream['outputDuration'] as num).round() : 0,
      kbps: live ? _uploadRate((stream['outputBytes'] as num).round()) : null,
      skippedFrames: (stream['outputSkippedFrames'] as num).round(),
      totalFrames: (stream['outputTotalFrames'] as num).round(),
      recording: record['outputActive'] as bool,
      recordingMs: (record['outputDuration'] as num).round(),
      clips: clips?['outputActive'] == true,
    );
  }

  int? _uploadRate(int bytes) {
    if (!_rate.isRunning) {
      _bytes = bytes;
      _rate.start();
    } else if (_rate.elapsedMilliseconds >= _rateMs) {
      // Bytes times eight per millisecond is kilobits per second.
      _kbps = max(0, (bytes - _bytes) * 8 ~/ _rate.elapsedMilliseconds);
      _bytes = bytes;
      _rate.reset();
    }
    return _kbps;
  }

  Future<ObsModel> _readLists() async {
    final sceneList = await _client.request('GetSceneList');
    final scenes =
        (sceneList['scenes'] as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .toList()
          // OBS counts its scenes from the bottom of its list.
          ..sort(
            (a, b) =>
                (b['sceneIndex'] as int).compareTo(a['sceneIndex'] as int),
          );
    final current = sceneList['currentProgramSceneName'] as String?;
    return ObsModel(
      phase: ObsPhase.ready,
      scenes: [
        for (final scene in scenes)
          ObsSceneModel(
            key: scene['sceneUuid'] as String? ?? scene['sceneName'] as String,
            name: scene['sceneName'] as String,
          ),
      ],
      currentScene: current,
      sources: await _readSources(current),
    );
  }

  Future<List<ObsSourceModel>> _readSources(String? scene) async {
    final special = await _client.request('GetSpecialInputs');
    final microphones = {
      for (final name in ['mic1', 'mic2', 'mic3', 'mic4']) ?special[name],
    };
    final shown = await _shownIn(scene);
    final list = await _client.request('GetInputList');
    final sources = <ObsSourceModel>[];
    for (final input
        in (list['inputs'] as List<dynamic>).cast<Map<String, dynamic>>()) {
      final name = input['inputName'] as String;
      final key = input['inputUuid'] as String? ?? name;
      final kind = input['unversionedInputKind'] ?? input['inputKind'];
      if (kind == _cameraKind) {
        sources.add(
          ObsSourceModel(
            key: key,
            name: name,
            kind: ObsSourceKind.camera,
            on: shown.contains(name),
          ),
        );
        continue;
      }
      // Inputs without sound answer these with an error.
      final mute = await _tryRequest('GetInputMute', {'inputName': name});
      final volume = await _tryRequest('GetInputVolume', {'inputName': name});
      if (mute == null || volume == null) continue;
      final mul = (volume['inputVolumeMul'] as num).toDouble();
      sources.add(
        ObsSourceModel(
          key: key,
          name: name,
          kind: microphones.contains(name) || kind == _microphoneKind
              ? ObsSourceKind.microphone
              : ObsSourceKind.audio,
          on: mute['inputMuted'] != true,
          level: (pow(mul.clamp(0, 1), 1 / 3) * 100).round(),
        ),
      );
    }
    // The microphone OBS calls its first one leads.
    final first = special['mic1'];
    return [
      ...sources.where((source) => source.name == first),
      ...sources.where((source) => source.name != first),
    ];
  }

  Future<Set<String>> _shownIn(String? scene) async {
    if (scene == null) return const {};
    final list = await _tryRequest('GetSceneItemList', {'sceneName': scene});
    return {
      for (final item in list?['sceneItems'] as List<dynamic>? ?? const [])
        if (item case {
          'sourceName': final String name,
          'sceneItemEnabled': true,
        })
          name,
    };
  }

  /// Null when OBS says no.
  Future<Map<String, dynamic>?> _tryRequest(
    String type, [
    Map<String, dynamic> data = const {},
  ]) async {
    try {
      return await _client.request(type, data);
    } on ObsRequestException {
      return null;
    }
  }
}
