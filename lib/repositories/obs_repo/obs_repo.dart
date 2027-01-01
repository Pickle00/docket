import 'dart:async';
import 'dart:math';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/obs_client.dart';
import 'package:docket/models/obs_model/obs_model.dart';
import 'package:docket/repositories/obs_repo/obs_reader.dart';

/// Follows and controls OBS on this PC. It only connects while somebody
/// watches and a password is set.
class ObsRepo {
  ObsRepo({required Stream<String?> password, int port = ObsClient.defaultPort})
    : _passwords = password,
      _port = port;

  static const Duration _every = Duration(seconds: 1);

  /// Gathers the many events of one change, such as a dragged volume.
  static const Duration _soon = Duration(milliseconds: 200);

  /// OBS answers this while it changes its scene collection.
  static const int _notReady = 207;

  final Stream<String?> _passwords;
  final int _port;
  final StreamController<ObsModel> _changes = StreamController.broadcast();

  StreamSubscription<String?>? _passwordChanges;
  Timer? _timer;
  Timer? _soonTimer;
  ObsClient? _client;
  ObsReader? _reader;
  ObsModel? _model;
  String? _password;
  int _listeners = 0;
  int _generation = 0;
  int _clipsSaved = 0;
  bool _refused = false;
  bool _busy = false;

  /// What OBS reports now, and every change after it.
  Stream<ObsModel> watch() => Stream.multi((listener) {
    final changes = _changes.stream.listen(listener.add);
    if (++_listeners == 1) _start();
    if (_model case final model?) listener.add(model);
    listener.onCancel = () async {
      await changes.cancel();
      if (--_listeners == 0) await _stop();
    };
  });

  /// Reads the scenes and sources again, or tries a refused password once
  /// more.
  Future<void> refresh() async {
    _refused = false;
    _reader?.stale = true;
    await _tick();
  }

  Future<void> selectScene(String name) =>
      _command('SetCurrentProgramScene', {'sceneName': name});

  Future<void> setStreaming({required bool on}) =>
      _command(on ? 'StartStream' : 'StopStream');

  Future<void> setRecording({required bool on}) =>
      _command(on ? 'StartRecord' : 'StopRecord');

  Future<void> saveClip() async {
    if (_client == null) return;
    await _command('SaveReplayBuffer');
    _clipsSaved++;
  }

  Future<void> setMuted(String input, {required bool muted}) =>
      _command('SetInputMute', {'inputName': input, 'inputMuted': muted});

  /// Also unmutes the input.
  Future<void> setLevel(String input, int level) async {
    // A cubic curve, so that the bar moves evenly to the ear.
    final share = level.clamp(0, 100) / 100;
    await _command('SetInputVolume', {
      'inputName': input,
      'inputVolumeMul': pow(share, 3).toDouble(),
    });
    await setMuted(input, muted: false);
  }

  /// Shows or hides a camera in the current scene.
  Future<void> setShown(String source, {required bool shown}) async {
    final client = _client;
    final scene = _model?.currentScene;
    if (client == null || scene == null) return;
    final list = await client.request('GetSceneItemList', {'sceneName': scene});
    for (final item in list['sceneItems'] as List<dynamic>) {
      if (item case {
        'sourceName': final String name,
        'sceneItemId': final int id,
      } when name == source) {
        await _command('SetSceneItemEnabled', {
          'sceneName': scene,
          'sceneItemId': id,
          'sceneItemEnabled': shown,
        });
      }
    }
  }

  Future<void> _command(
    String type, [
    Map<String, dynamic> data = const {},
  ]) async {
    final client = _client;
    if (client == null) return;
    await client.request(type, data);
    _readSoon();
  }

  void _start() {
    _passwordChanges = _passwords.distinct().listen(
      onError: (Object _) {
        // Without the password there is nothing to connect with.
        _publish(const ObsModel(phase: ObsPhase.off));
      },
      (password) {
        _password = password;
        _refused = false;
        _drop();
        _publish(
          ObsModel(phase: password == null ? ObsPhase.off : ObsPhase.closed),
        );
        unawaited(_tick());
      },
    );
    _timer = Timer.periodic(_every, (_) => unawaited(_tick()));
  }

  Future<void> _stop() async {
    _timer?.cancel();
    _soonTimer?.cancel();
    _soonTimer = null;
    final passwords = _passwordChanges;
    _passwordChanges = null;
    _drop();
    _model = null;
    await passwords?.cancel();
  }

  void _drop() {
    _generation++;
    final client = _client;
    _client = null;
    _reader = null;
    unawaited(client?.close());
  }

  void _readSoon() {
    _soonTimer ??= Timer(_soon, () {
      _soonTimer = null;
      unawaited(_tick());
    });
  }

  /// Connects if needed, then reads. One at a time.
  Future<void> _tick() async {
    final password = _password;
    // A refused password is not tried again until it changes.
    if (_busy || _refused || password == null || _listeners == 0) return;
    _busy = true;
    final generation = _generation;
    try {
      var client = _client;
      if (client == null) {
        client = await ObsClient.connect(password, port: _port);
        if (generation != _generation) return unawaited(client.close());
        _attach(client);
      }
      final model = await _reader!.read(_model);
      if (generation != _generation) return;
      _publish(model.copyWith(clipsSaved: _clipsSaved));
    } on ObsPasswordException {
      if (generation != _generation) return;
      _refused = true;
      _drop();
      _publish(const ObsModel(phase: ObsPhase.refused));
    } on ObsRequestException catch (e) {
      if (e.code != _notReady) _lost(generation);
    } on NetworkException {
      _lost(generation);
    } on TypeError {
      // An answer of an unexpected shape.
      _lost(generation);
    } finally {
      _busy = false;
    }
  }

  void _attach(ObsClient client) {
    _client = client;
    final reader = _reader = ObsReader(client);
    client.events.listen((_) {
      reader.stale = true;
      _readSoon();
    });
    unawaited(
      client.done.then((_) {
        if (identical(_client, client)) _lost(_generation);
      }),
    );
  }

  void _lost(int generation) {
    if (generation != _generation) return;
    _drop();
    _publish(const ObsModel(phase: ObsPhase.closed));
  }

  void _publish(ObsModel model) {
    if (_listeners == 0 || model == _model) return;
    _model = model;
    _changes.add(model);
  }
}
