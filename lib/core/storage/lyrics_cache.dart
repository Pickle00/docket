import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:path_provider/path_provider.dart';

/// Lyrics that were looked up before, one small file per song.
class LyricsCache {
  LyricsCache({Future<Directory> Function()? folder})
    : _folder = folder ?? _defaultFolder;

  /// Lyrics may be added later, so "none" is looked up again after a while.
  static const Duration _recheckNone = Duration(days: 14);

  final Future<Directory> Function() _folder;

  static Future<Directory> _defaultFolder() async => Directory(
    '${(await getApplicationSupportDirectory()).path}'
    '${Platform.pathSeparator}lyrics',
  );

  Future<LyricsModel?> read(String song) async {
    try {
      final file = await _file(song);
      if (!file.existsSync()) return null;
      final lyrics = LyricsModel.fromJson(
        jsonDecode(await file.readAsString()) as Map<String, dynamic>,
      );
      final age = DateTime.now().difference(file.lastModifiedSync());
      return lyrics.kind == LyricsKind.none && age > _recheckNone
          ? null
          : lyrics;
    } catch (_) {
      // An unreadable file is the same as none. It is replaced afterwards.
      return null;
    }
  }

  Future<void> write(String song, LyricsModel lyrics) async {
    try {
      final file = await _file(song);
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode(lyrics.toJson()));
    } on FileSystemException {
      // Without a saved copy the song is only looked up again next time.
    }
  }

  Future<File> _file(String song) async => File(
    '${(await _folder()).path}${Platform.pathSeparator}'
    '${sha1.convert(utf8.encode(song))}.json',
  );
}
