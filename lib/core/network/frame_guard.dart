import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docket/core/network/link_protocol.dart';

/// Reads WebSocket frame headers as bytes arrive and spots messages that are
/// too large, before dart:io collects them in memory.
class FrameGuard {
  FrameGuard({
    this.maxTextBytes = LinkProtocol.maxTextBytes,
    this.maxBinaryBytes = LinkProtocol.maxImageBytes,
  });

  final int maxTextBytes;
  final int maxBinaryBytes;

  static const int _continuation = 0;
  static const int _text = 1;
  static const int _binary = 2;
  static const int _firstControl = 8;
  static const int _maxControlBytes = 125;

  final List<int> _header = [];
  int _payloadLeft = 0;
  int _messageBytes = 0;
  int _messageLimit = 0;

  /// Returns false when the data breaks a limit.
  bool accept(List<int> data) {
    var i = 0;
    while (i < data.length) {
      if (_payloadLeft > 0) {
        final available = data.length - i;
        final skipped = available < _payloadLeft ? available : _payloadLeft;
        _payloadLeft -= skipped;
        i += skipped;
        continue;
      }
      _header.add(data[i++]);
      final needed = _headerLength();
      if (needed == null || _header.length < needed) continue;
      if (!_openFrame()) return false;
      _header.clear();
    }
    return true;
  }

  int? _headerLength() {
    if (_header.length < 2) return null;
    final short = _header[1] & 0x7f;
    final extended = switch (short) {
      126 => 2,
      127 => 8,
      _ => 0,
    };
    final mask = (_header[1] & 0x80) != 0 ? 4 : 0;
    return 2 + extended + mask;
  }

  bool _openFrame() {
    final opcode = _header[0] & 0x0f;
    final compressed = (_header[0] & 0x70) != 0;
    if (compressed) return false;

    final length = _payloadLength();
    if (length == null) return false;

    if (opcode >= _firstControl) {
      if (length > _maxControlBytes) return false;
      _payloadLeft = length;
      return true;
    }
    switch (opcode) {
      case _text:
        _messageBytes = 0;
        _messageLimit = maxTextBytes;
      case _binary:
        _messageBytes = 0;
        _messageLimit = maxBinaryBytes;
      case _continuation:
        break;
      default:
        return false;
    }
    _messageBytes += length;
    if (_messageBytes > _messageLimit) return false;
    _payloadLeft = length;
    return true;
  }

  int? _payloadLength() {
    final short = _header[1] & 0x7f;
    if (short < 126) return short;
    if (short == 126) return (_header[2] << 8) | _header[3];
    // Anything above 32 bits is far beyond every limit.
    if (_header.sublist(2, 6).any((byte) => byte != 0)) return null;
    return _header
        .sublist(6, 10)
        .fold<int>(0, (sum, byte) => (sum << 8) | byte);
  }
}

/// A socket that is cut off as soon as [FrameGuard] rejects incoming data.
class GuardedSocket extends Stream<Uint8List> implements Socket {
  GuardedSocket(this._socket, this._guard);

  final Socket _socket;
  final FrameGuard _guard;

  @override
  StreamSubscription<Uint8List> listen(
    void Function(Uint8List event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    return _socket
        .transform(
          StreamTransformer<Uint8List, Uint8List>.fromHandlers(
            handleData: (data, sink) {
              if (_guard.accept(data)) {
                sink.add(data);
              } else {
                sink.close();
                _socket.destroy();
              }
            },
          ),
        )
        .listen(
          onData,
          onError: onError,
          onDone: onDone,
          cancelOnError: cancelOnError,
        );
  }

  @override
  Encoding get encoding => _socket.encoding;
  @override
  set encoding(Encoding value) => _socket.encoding = value;
  @override
  InternetAddress get address => _socket.address;
  @override
  InternetAddress get remoteAddress => _socket.remoteAddress;
  @override
  int get port => _socket.port;
  @override
  int get remotePort => _socket.remotePort;
  @override
  Future<dynamic> get done => _socket.done;
  @override
  void add(List<int> data) => _socket.add(data);
  @override
  void addError(Object error, [StackTrace? stackTrace]) =>
      _socket.addError(error, stackTrace);
  @override
  Future<dynamic> addStream(Stream<List<int>> stream) =>
      _socket.addStream(stream);
  @override
  Future<dynamic> close() => _socket.close();
  @override
  void destroy() => _socket.destroy();
  @override
  Future<dynamic> flush() => _socket.flush();
  @override
  Uint8List getRawOption(RawSocketOption option) =>
      _socket.getRawOption(option);
  @override
  bool setOption(SocketOption option, bool enabled) =>
      _socket.setOption(option, enabled);
  @override
  void setRawOption(RawSocketOption option) => _socket.setRawOption(option);
  @override
  void write(Object? object) => _socket.write(object);
  @override
  void writeAll(Iterable<dynamic> objects, [String separator = '']) =>
      _socket.writeAll(objects, separator);
  @override
  void writeCharCode(int charCode) => _socket.writeCharCode(charCode);
  @override
  void writeln([Object? object = '']) => _socket.writeln(object);
}
