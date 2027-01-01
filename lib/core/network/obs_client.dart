import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:docket/core/errors/app_exceptions.dart';

/// One connection to OBS on this PC, speaking its obs-websocket protocol 5.
class ObsClient {
  ObsClient._(this._socket, this._password);

  static const int defaultPort = 4455;
  static const Duration _wait = Duration(seconds: 5);

  static const int _hello = 0;
  static const int _identify = 1;
  static const int _identified = 2;
  static const int _event = 5;
  static const int _request = 6;
  static const int _response = 7;

  /// General, scenes, inputs, outputs, and scene items.
  static const int _subscriptions = 1 | 4 | 8 | 64 | 128;
  static const int _authenticationFailed = 4009;

  final WebSocket _socket;
  final String _password;
  final Completer<void> _ready = Completer();
  final Completer<void> _done = Completer();
  final StreamController<void> _events = StreamController.broadcast();
  final Map<String, Completer<Map<String, dynamic>>> _pending = {};
  int _lastId = 0;

  /// Fires when something changed in OBS.
  Stream<void> get events => _events.stream;

  Future<void> get done => _done.future;

  /// Only ever connects to this PC.
  static Future<ObsClient> connect(
    String password, {
    int port = defaultPort,
  }) async {
    final WebSocket socket;
    try {
      socket = await WebSocket.connect(
        'ws://127.0.0.1:$port',
        protocols: ['obswebsocket.json'],
      ).timeout(_wait);
    } catch (e) {
      throw NetworkException(e.runtimeType.toString());
    }
    final client = ObsClient._(socket, password);
    socket.listen(
      client._onData,
      onError: (Object _) {},
      onDone: client._onDone,
    );
    try {
      await client._ready.future.timeout(_wait);
    } on TimeoutException {
      await client.close();
      throw const NetworkException('OBS did not answer');
    }
    return client;
  }

  Future<Map<String, dynamic>> request(
    String type, [
    Map<String, dynamic> data = const {},
  ]) {
    if (_done.isCompleted) {
      return Future.error(const NetworkException('Connection closed'));
    }
    final id = '${++_lastId}';
    final completer = Completer<Map<String, dynamic>>();
    _pending[id] = completer;
    _send(_request, {
      'requestType': type,
      'requestId': id,
      'requestData': data,
    });
    return completer.future.timeout(
      _wait,
      onTimeout: () {
        _pending.remove(id);
        throw const NetworkException('OBS did not answer');
      },
    );
  }

  Future<void> close() => _socket.close();

  void _send(int op, Map<String, dynamic> data) =>
      _socket.add(jsonEncode({'op': op, 'd': data}));

  void _onData(Object? text) {
    try {
      final message = jsonDecode(text! as String) as Map<String, dynamic>;
      final data = message['d'] as Map<String, dynamic>;
      switch (message['op']) {
        case _hello:
          _sendIdentify(data['authentication'] as Map<String, dynamic>?);
        case _identified:
          if (!_ready.isCompleted) _ready.complete();
        case _event:
          _events.add(null);
        case _response:
          _onResponse(data);
      }
    } catch (_) {
      // Anything that makes no sense is left alone.
    }
  }

  void _sendIdentify(Map<String, dynamic>? authentication) => _send(_identify, {
    'rpcVersion': 1,
    'eventSubscriptions': _subscriptions,
    if (authentication != null)
      'authentication': _hash(
        _hash('$_password${authentication['salt']}') +
            (authentication['challenge'] as String),
      ),
  });

  String _hash(String text) =>
      base64.encode(sha256.convert(utf8.encode(text)).bytes);

  void _onResponse(Map<String, dynamic> data) {
    final completer = _pending.remove(data['requestId']);
    if (completer == null) return;
    final status = data['requestStatus'] as Map<String, dynamic>;
    if (status['result'] == true) {
      completer.complete(
        data['responseData'] as Map<String, dynamic>? ?? const {},
      );
    } else {
      completer.completeError(ObsRequestException(status['code'] as int));
    }
  }

  void _onDone() {
    final Exception reason = _socket.closeCode == _authenticationFailed
        ? const ObsPasswordException()
        : const NetworkException('Connection closed');
    if (!_ready.isCompleted) _ready.completeError(reason);
    for (final pending in _pending.values) {
      pending.completeError(reason);
    }
    _pending.clear();
    if (!_done.isCompleted) _done.complete();
    unawaited(_events.close());
  }
}
