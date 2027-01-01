import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';

/// One encrypted connection, carrying checked messages in both directions.
class LinkChannel {
  LinkChannel({
    required WebSocket socket,
    required this.phoneFingerprint,
    required this.remoteHost,
    required int maxIncomingPerSecond,
    required Duration ping,
  }) : _socket = socket,
       _maxIncomingPerSecond = maxIncomingPerSecond {
    _socket.pingInterval = ping;
    _socket.listen(
      _onData,
      onError: (Object _) => close(),
      onDone: _finish,
      cancelOnError: true,
    );
  }

  final WebSocket _socket;
  final int _maxIncomingPerSecond;

  /// Fingerprint of the phone's certificate, as seen on this connection.
  final String phoneFingerprint;
  final String remoteHost;

  final StreamController<LinkMessageModel> _messages = StreamController();
  final Completer<void> _done = Completer<void>();
  final Stopwatch _window = Stopwatch()..start();
  int _inWindow = 0;

  Stream<LinkMessageModel> get messages => _messages.stream;
  Future<void> get done => _done.future;
  bool get isClosed => _done.isCompleted;

  void send(String type, [Map<String, dynamic> data = const {}]) {
    if (isClosed) return;
    final message = LinkMessageModel(
      v: LinkProtocol.version,
      type: type,
      data: data,
    );
    _socket.add(jsonEncode(message.toJson()));
  }

  void sendImage(Uint8List bytes) {
    if (!isClosed) _socket.add(bytes);
  }

  Future<void> close([int code = WebSocketStatus.normalClosure]) async {
    if (isClosed) return;
    // The reply to a close frame may never come, so nobody waits for it.
    unawaited(_socket.close(code).catchError((Object _) => null));
    _finish();
  }

  void _onData(Object? data) {
    if (isClosed) return;
    if (_isTooFast()) {
      close(WebSocketStatus.policyViolation);
      return;
    }
    try {
      _messages.add(
        data is Uint8List
            // Kept in line with the text messages, so their order survives.
            ? LinkMessageModel(
                v: LinkProtocol.version,
                type: LinkMessageType.image,
                data: {'bytes': data},
              )
            : LinkMessageModel.fromJson(
                jsonDecode(data! as String) as Map<String, dynamic>,
              ),
      );
    } catch (_) {
      close(WebSocketStatus.unsupportedData);
    }
  }

  bool _isTooFast() {
    if (_window.elapsed >= const Duration(seconds: 1)) {
      _window.reset();
      _inWindow = 0;
    }
    return ++_inWindow > _maxIncomingPerSecond;
  }

  void _finish() {
    if (_done.isCompleted) return;
    _done.complete();
    unawaited(_messages.close());
  }
}
