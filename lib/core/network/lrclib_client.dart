import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:docket/core/errors/app_exceptions.dart';

/// LRCLIB, a free lyrics database that needs no account. It only ever sees the
/// details of the song.
class LrclibClient {
  static const String _host = 'lrclib.net';
  static const Duration _timeout = Duration(seconds: 20);
  static const int _maxBytes = 4 * 1024 * 1024;

  final HttpClient _http = HttpClient()
    ..connectionTimeout = const Duration(seconds: 10)
    ..userAgent = 'lyrics-client/1.0';

  /// The one entry that matches exactly, or null.
  Future<Map<String, dynamic>?> get({
    required String title,
    required String artist,
    required String album,
    required int seconds,
  }) async =>
      await _read('/api/get', {
            'track_name': title,
            'artist_name': artist,
            'album_name': album,
            'duration': '$seconds',
          })
          as Map<String, dynamic>?;

  /// Everything that looks similar, best first.
  Future<List<Map<String, dynamic>>> search({
    required String title,
    required String artist,
  }) async {
    final found = await _read('/api/search', {
      'track_name': title,
      'artist_name': artist,
    });
    return [
      for (final entry in found as List<dynamic>? ?? const [])
        entry as Map<String, dynamic>,
    ];
  }

  Future<Object?> _read(String path, Map<String, String> query) async {
    try {
      return await _request(Uri.https(_host, path, query)).timeout(_timeout);
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException(e.runtimeType.toString());
    }
  }

  Future<Object?> _request(Uri uri) async {
    final response = await (await _http.getUrl(uri)).close();
    if (response.statusCode == HttpStatus.notFound) {
      await response.drain<void>();
      return null;
    }
    if (response.statusCode != HttpStatus.ok) {
      await response.drain<void>();
      throw NetworkException('Status ${response.statusCode}');
    }
    final bytes = BytesBuilder(copy: false);
    await for (final part in response) {
      bytes.add(part);
      if (bytes.length > _maxBytes) {
        throw const NetworkException('Answer too large');
      }
    }
    return jsonDecode(utf8.decode(bytes.takeBytes()));
  }
}
