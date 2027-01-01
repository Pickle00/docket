import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docket/core/network/extension_protocol.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/services/music_player.dart';
import 'package:docket/core/utils/youtube_utils.dart';
import 'package:docket/models/extension_link_model/extension_link_model.dart';
import 'package:docket/models/song_model/song_model.dart';

/// YouTube Music, as the Docket browser extension reports it. It only listens
/// on this PC, only once a key exists, and only lets in the extension that
/// knows the key.
class YoutubeMusicService implements MusicPlayer {
  YoutubeMusicService({
    required Stream<String?> key,
    int port = ExtensionProtocol.port,
  }) : _keys = key,
       _port = port;

  final Stream<String?> _keys;
  final int _port;

  final StreamController<PlayerModel?> _songs = StreamController.broadcast();
  final StreamController<ExtensionLink> _links = StreamController.broadcast();
  StreamSubscription<String?>? _keySubscription;
  HttpServer? _server;
  WebSocket? _extension;
  String? _key;
  int _listeners = 0;
  PlayerModel? _song;
  ({String title, String artist, Uint8List bytes})? _cover;
  ExtensionLink _link = ExtensionLink.off;

  /// The state now, and every change after it.
  Stream<ExtensionLink> get link => Stream.multi((listener) {
    listener.add(_link);
    final changes = _links.stream.listen(listener.add);
    listener.onCancel = changes.cancel;
  });

  void start() => _keySubscription ??= _keys.distinct().listen(
    _onKey,
    onError: (Object _) => _show(ExtensionLink.failed),
  );

  Future<void> stop() async {
    await _keySubscription?.cancel();
    _keySubscription = null;
    await _close();
  }

  @override
  Stream<PlayerModel?> watch() => Stream.multi((listener) {
    final songs = _songs.stream.listen(listener.add);
    if (++_listeners == 1) _send({'type': 'resume'});
    listener.add(_song);
    listener.onCancel = () async {
      await songs.cancel();
      if (--_listeners > 0) return;
      _song = null;
      _send({'type': 'pause'});
    };
  });

  @override
  Future<void> control(MusicCommand command) async =>
      _send({'type': 'command', 'action': command.name});

  Future<void> _onKey(String? key) async {
    await _close();
    _key = key;
    if (key == null) return _show(ExtensionLink.off);
    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, _port);
    } on SocketException {
      return _show(ExtensionLink.failed);
    }
    _server!.listen(_onRequest);
    _show(ExtensionLink.waiting);
  }

  Future<void> _close() async {
    final extension = _extension;
    final server = _server;
    _extension = null;
    _server = null;
    unawaited(extension?.close().catchError((Object _) => null));
    await server?.close(force: true);
    _onSong(null);
  }

  Future<void> _onRequest(HttpRequest request) async {
    // Websites cannot fake where they come from, so none of them gets in.
    if (request.uri.path != ExtensionProtocol.path ||
        request.headers.value('origin') != ExtensionProtocol.origin ||
        !WebSocketTransformer.isUpgradeRequest(request)) {
      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
      return;
    }
    // Uncompressed, so a small message cannot unpack into a huge one.
    final socket = await WebSocketTransformer.upgrade(
      request,
      compression: CompressionOptions.compressionOff,
    );
    socket.pingInterval = const Duration(seconds: 10);
    _serve(socket);
  }

  void _serve(WebSocket socket) {
    var trusted = false;
    var inSecond = 0;
    final second = Stopwatch()..start();
    final deadline = Timer(
      ExtensionProtocol.helloWithin,
      () => socket.close(ExtensionProtocol.wrongKey),
    );

    void onData(Object? data) {
      if (second.elapsed >= const Duration(seconds: 1)) {
        second.reset();
        inSecond = 0;
      }
      if (data is! String ||
          data.length > ExtensionProtocol.maxMessageLength ||
          ++inSecond > ExtensionProtocol.maxPerSecond) {
        socket.close(WebSocketStatus.policyViolation);
        return;
      }
      final message = readExtensionMessage(data);
      if (message == null) return;
      if (!trusted) {
        deadline.cancel();
        if (!_isKey(message)) {
          socket.close(ExtensionProtocol.wrongKey);
          return;
        }
        trusted = true;
        _welcome(socket);
      } else if (identical(socket, _extension)) {
        _onMessage(message);
      }
    }

    socket.listen(
      onData,
      onError: (Object _) {},
      onDone: () {
        deadline.cancel();
        if (!identical(socket, _extension)) return;
        _extension = null;
        _onSong(null);
        _show(ExtensionLink.waiting);
      },
    );
  }

  bool _isKey(Map<String, dynamic> message) {
    final given = message['key'];
    final key = _key;
    return message['type'] == 'hello' &&
        given is String &&
        key != null &&
        LinkSecurity.sameBytes(utf8.encode(given), utf8.encode(key));
  }

  /// The newest connection replaces the one before, as after a reload.
  void _welcome(WebSocket socket) {
    unawaited(_extension?.close().catchError((Object _) => null));
    _extension = socket;
    _send({'type': 'welcome'});
    _send({'type': _listeners > 0 ? 'resume' : 'pause'});
    _show(ExtensionLink.linked);
  }

  void _onMessage(Map<String, dynamic> message) {
    switch (message['type']) {
      case 'state':
        _onSong(youtubeSong(message['song'], _cover));
      case 'cover':
        _cover = youtubeCover(message) ?? _cover;
        if (_song case final song?) _onSong(withCover(song, _cover));
      case 'ping':
        _send({'type': 'pong'});
    }
  }

  void _onSong(PlayerModel? song) {
    if (song == null && _song == null) return;
    _song = song;
    _songs.add(song);
  }

  void _send(Map<String, dynamic> message) =>
      _extension?.add(jsonEncode(message));

  void _show(ExtensionLink link) {
    _link = link;
    _links.add(link);
  }
}
