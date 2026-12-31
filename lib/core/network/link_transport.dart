import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/frame_guard.dart';
import 'package:docket/core/network/link_channel.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/core/security/phone_certificate.dart';

const String _webSocketGuid = '258EAFA5-E914-47DA-95CA-C5AB0DC85B11';

String _acceptKey(String key) =>
    base64.encode(sha1.convert(utf8.encode('$key$_webSocketGuid')).bytes);

WebSocket _guarded(Socket socket, {required bool serverSide}) =>
    WebSocket.fromUpgradedSocket(
      GuardedSocket(socket, FrameGuard()),
      serverSide: serverSide,
      compression: CompressionOptions.compressionOff,
    );

/// The phone's side: an encrypted server that PCs connect to.
class LinkServer {
  LinkServer._(this._server, this._fingerprint, this._ping, this._onChannel) {
    _server.listen(_onRequest, onError: (Object _) {});
  }

  final HttpServer _server;
  final String _fingerprint;
  final Duration _ping;
  final void Function(LinkChannel channel) _onChannel;

  int get port => _server.port;

  static Future<LinkServer> start({
    required PhoneCertificate certificate,
    required Duration ping,
    required void Function(LinkChannel channel) onChannel,
    int port = LinkProtocol.defaultPort,
  }) async {
    final context = SecurityContext(withTrustedRoots: false)
      ..minimumTlsProtocolVersion = TlsProtocolVersion.tls1_3
      ..useCertificateChainBytes(utf8.encode(certificate.certificatePem))
      ..usePrivateKeyBytes(utf8.encode(certificate.privateKeyPem));
    HttpServer server;
    try {
      server = await _bind(port, context);
    } on SocketException {
      // Another program uses the usual port. PCs learn the real one when
      // searching, and it is shown next to the address.
      try {
        server = await _bind(0, context);
      } on SocketException catch (e) {
        throw NetworkException(e.message);
      }
    }
    return LinkServer._(
      server,
      PhoneCertificate.fingerprintOf(certificate.certificatePem),
      ping,
      onChannel,
    );
  }

  static Future<HttpServer> _bind(int port, SecurityContext context) =>
      HttpServer.bindSecure(InternetAddress.anyIPv4, port, context);

  Future<void> stop() => _server.close(force: true);

  Future<void> _onRequest(HttpRequest request) async {
    try {
      final key = request.headers.value('sec-websocket-key');
      // Browsers always send an origin. Docket never does, so a website that
      // tries to reach the phone is turned away here.
      final fromWebsite = request.headers.value('origin') != null;
      if (key == null ||
          fromWebsite ||
          request.uri.path != LinkProtocol.path ||
          !WebSocketTransformer.isUpgradeRequest(request)) {
        request.response.statusCode = HttpStatus.notFound;
        await request.response.close();
        return;
      }
      final host = request.connectionInfo?.remoteAddress.address ?? '';
      final response = request.response
        ..statusCode = HttpStatus.switchingProtocols
        ..headers.set(HttpHeaders.connectionHeader, 'Upgrade')
        ..headers.set(HttpHeaders.upgradeHeader, 'websocket')
        ..headers.set('Sec-WebSocket-Accept', _acceptKey(key))
        ..headers.contentLength = 0;
      final socket = await response.detachSocket();
      _onChannel(
        LinkChannel(
          socket: _guarded(socket, serverSide: true),
          phoneFingerprint: _fingerprint,
          remoteHost: host,
          maxIncomingPerSecond: LinkProtocol.maxMessagesPerSecondFromPc,
          ping: _ping,
        ),
      );
    } on Exception {
      // The caller went away halfway. There is nobody left to answer.
    }
  }
}

/// The PC's side: opens encrypted connections to a phone.
abstract final class LinkDialer {
  /// With [expectedFingerprint] the phone must present that exact certificate.
  static Future<LinkChannel> dial({
    required String host,
    required int port,
    required LinkTimings timings,
    String? expectedFingerprint,
  }) async {
    String? seen;
    final client = HttpClient(context: _context())
      ..connectionTimeout = timings.connect
      ..findProxy = ((_) => 'DIRECT')
      ..badCertificateCallback = (certificate, _, _) {
        final fingerprint = seen = LinkSecurity.fingerprint(certificate.der);
        return expectedFingerprint == null ||
            LinkSecurity.sameBytes(
              utf8.encode(fingerprint),
              utf8.encode(expectedFingerprint),
            );
      };
    try {
      final socket = await _upgrade(
        client,
        Uri(scheme: 'https', host: host, port: port, path: LinkProtocol.path),
      ).timeout(timings.connect + timings.handshake);
      final fingerprint = seen;
      if (fingerprint == null) {
        socket.destroy();
        throw const NetworkException('No certificate was presented');
      }
      return LinkChannel(
        socket: _guarded(socket, serverSide: false),
        phoneFingerprint: fingerprint,
        remoteHost: host,
        maxIncomingPerSecond: LinkProtocol.maxMessagesPerSecondFromPhone,
        ping: timings.ping,
      );
    } on NetworkException {
      rethrow;
    } catch (e) {
      if (expectedFingerprint != null &&
          seen != null &&
          seen != expectedFingerprint) {
        throw const IdentityChangedException();
      }
      throw NetworkException(e.runtimeType.toString());
    } finally {
      client.close();
    }
  }

  static SecurityContext _context() =>
      SecurityContext(withTrustedRoots: false)
        ..minimumTlsProtocolVersion = TlsProtocolVersion.tls1_3;

  static Future<Socket> _upgrade(HttpClient client, Uri uri) async {
    final key = base64.encode(LinkSecurity.randomBytes(16));
    final request = await client.openUrl('GET', uri);
    request.headers
      ..set(HttpHeaders.connectionHeader, 'Upgrade')
      ..set(HttpHeaders.upgradeHeader, 'websocket')
      ..set('Sec-WebSocket-Key', key)
      ..set('Sec-WebSocket-Version', '13');
    final response = await request.close();
    if (response.statusCode != HttpStatus.switchingProtocols ||
        response.headers.value('Sec-WebSocket-Accept') != _acceptKey(key)) {
      throw const NetworkException('That address is not a Docket phone');
    }
    return response.detachSocket();
  }
}
