import 'package:docket/models/lyrics_model/lyrics_model.dart';

const int _maxLines = 1000;
const int _maxLineLength = 300;

final RegExp _timeTag = RegExp(r'\[(\d{1,3}):(\d{1,2})(?:[.:](\d{1,3}))?\]');

/// Notes such as "(feat. ...)" or "[Official Video]" that stores add to titles.
final RegExp _titleNote = RegExp(
  r'\s*[\(\[][^)\]]*\b(feat|ft|with|remaster(ed)?|official|video|audio|lyrics?|'
  r'visuali[sz]er|version|edit|mono|stereo|bonus|deluxe|explicit)\b[^)\]]*[\)\]]',
  caseSensitive: false,
);
final RegExp _titleEnding = RegExp(
  r'\s+-\s+.*\b(remaster(ed)?|version|edit|mono|stereo|single|bonus|mix)\b.*$',
  caseSensitive: false,
);
final RegExp _titleGuest = RegExp(
  r'\s+(feat\.?|ft\.?)\s.*$',
  caseSensitive: false,
);
final RegExp _artistBreak = RegExp(
  r'\s*(,|;|&|•|\s+x\s+|\s+and\s+|\s+feat\.?\s+|\s+ft\.?\s+)\s*',
  caseSensitive: false,
);

/// The title without notes about guests, remasters, or videos.
String cleanTitle(String title) {
  final cleaned = title
      .replaceAll(_titleNote, '')
      .replaceAll(_titleEnding, '')
      .replaceAll(_titleGuest, '')
      .trim();
  return cleaned.isEmpty ? title.trim() : cleaned;
}

/// The first of several artists.
String mainArtist(String artist) => artist
    .split(_artistBreak)
    .firstWhere((name) => name.trim().isNotEmpty, orElse: () => artist)
    .trim();

String _plainForm(String text) =>
    text.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '');

bool isSameTitle(String a, String b) =>
    _plainForm(cleanTitle(a)) == _plainForm(cleanTitle(b));

/// Whether both names include the same main artist.
bool isSameArtist(String a, String b) {
  final first = _plainForm(mainArtist(a));
  final second = _plainForm(mainArtist(b));
  if (first.isEmpty || second.isEmpty) return false;
  return first == second ||
      _plainForm(a).contains(second) && second.length > 2 ||
      _plainForm(b).contains(first) && first.length > 2;
}

/// Reads the LRC format: a time in square brackets before every line.
LyricsModel parseSyncedLyrics(String lrc) {
  final lines = <LyricLineModel>[];
  for (final raw in lrc.split('\n')) {
    final tags = _timeTag.allMatches(raw).toList();
    if (tags.isEmpty) continue;
    final text = _clip(raw.substring(tags.last.end));
    // A chorus can have several times on one line.
    for (final tag in tags) {
      final fraction = (tag[3] ?? '0').padRight(3, '0');
      lines.add(
        LyricLineModel(
          timeMs:
              int.parse(tag[1]!) * 60000 +
              int.parse(tag[2]!) * 1000 +
              int.parse(fraction),
          text: text,
        ),
      );
    }
  }
  lines.sort((a, b) => a.timeMs!.compareTo(b.timeMs!));
  return lines.every((line) => line.text.isEmpty)
      ? const LyricsModel(kind: LyricsKind.none)
      : LyricsModel(
          kind: LyricsKind.synced,
          lines: lines.take(_maxLines).toList(),
        );
}

LyricsModel parsePlainLyrics(String text) {
  final lines = [
    for (final line in text.trim().split('\n').take(_maxLines))
      LyricLineModel(text: _clip(line)),
  ];
  return lines.every((line) => line.text.isEmpty)
      ? const LyricsModel(kind: LyricsKind.none)
      : LyricsModel(kind: LyricsKind.plain, lines: lines);
}

/// The line being sung at [positionMs], or -1 before the first one.
int currentLine(List<LyricLineModel> lines, int positionMs) {
  var low = 0;
  var high = lines.length;
  while (low < high) {
    final middle = (low + high) ~/ 2;
    if ((lines[middle].timeMs ?? 0) <= positionMs) {
      low = middle + 1;
    } else {
      high = middle;
    }
  }
  return low - 1;
}

/// How long after [positionMs] the next line starts, or null after the last one.
Duration? timeToNextLine(List<LyricLineModel> lines, int positionMs) {
  final next = currentLine(lines, positionMs) + 1;
  if (next >= lines.length) return null;
  return Duration(milliseconds: (lines[next].timeMs ?? 0) - positionMs);
}

String _clip(String line) {
  final text = line.trim();
  return text.runes.length <= _maxLineLength
      ? text
      : String.fromCharCodes(text.runes.take(_maxLineLength));
}
