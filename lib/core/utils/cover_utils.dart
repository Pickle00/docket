import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart';

const int _maxSide = 600;
const int _jpegQuality = 88;

/// Spotify hands Windows a 300 pixel picture with its logo below the cover.
const int _brandedSide = 300;
const int _brandedLeft = 33;
const int _brandedCover = 234;

typedef PreparedCover = ({Uint8List jpeg, int color});

/// A square JPEG and its main color, or null when the file is not a picture.
/// Runs on another thread, because decoding takes a while.
Future<PreparedCover?> prepareCover(
  Uint8List file, {
  required bool trimSpotifyFrame,
}) => compute(_prepare, (file: file, trim: trimSpotifyFrame));

PreparedCover? _prepare(({Uint8List file, bool trim}) job) {
  final file = job.file;
  final Image? decoded;
  try {
    decoded = decodeImage(file);
  } catch (_) {
    return null;
  }
  if (decoded == null) return null;
  final cover = _square(job.trim ? _withoutBranding(decoded) : decoded);
  final side = min(cover.width, _maxSide);
  final sized = side == cover.width
      ? cover
      : copyResize(
          cover,
          width: side,
          height: side,
          interpolation: Interpolation.average,
        );
  return (
    jpeg: encodeJpg(sized.convert(numChannels: 3), quality: _jpegQuality),
    color: mainColor(sized),
  );
}

Image _withoutBranding(Image image) {
  if (image.width != _brandedSide || image.height != _brandedSide) return image;
  // Only the branded picture has an even strip on both sides of the cover.
  final corner = image.getPixel(0, 0);
  for (final x in [4, 16, 28, 272, 284, 296]) {
    for (var y = 0; y < _brandedSide; y += 30) {
      final pixel = image.getPixel(x, y);
      if ((pixel.r - corner.r).abs() > 6 ||
          (pixel.g - corner.g).abs() > 6 ||
          (pixel.b - corner.b).abs() > 6 ||
          (pixel.a - corner.a).abs() > 6) {
        return image;
      }
    }
  }
  return copyCrop(
    image,
    x: _brandedLeft,
    y: 0,
    width: _brandedCover,
    height: _brandedCover,
  );
}

Image _square(Image image) {
  if (image.width == image.height) return image;
  final side = min(image.width, image.height);
  return copyCrop(
    image,
    x: (image.width - side) ~/ 2,
    y: (image.height - side) ~/ 2,
    width: side,
    height: side,
  );
}

/// The color that covers the most of the picture, where strong colors count
/// for more than gray, black, and white. See-through parts do not count, and
/// black stands for a picture with nothing else.
int mainColor(Image image) {
  final small = copyResize(
    image,
    width: 64,
    height: 64,
    interpolation: Interpolation.average,
  );
  final groups = <int, ({double score, int r, int g, int b, int count})>{};
  for (final pixel in small) {
    if (pixel.a < pixel.maxChannelValue / 2) continue;
    final r = pixel.r.toInt();
    final g = pixel.g.toInt();
    final b = pixel.b.toInt();
    final strongest = max(r, max(g, b));
    final strength = strongest - min(r, min(g, b));
    final key = (r >> 5) << 10 | (g >> 5) << 5 | b >> 5;
    final old = groups[key] ?? (score: 0.0, r: 0, g: 0, b: 0, count: 0);
    groups[key] = (
      score: old.score + 0.1 + strength / 255,
      r: old.r + r,
      g: old.g + g,
      b: old.b + b,
      count: old.count + 1,
    );
  }
  if (groups.isEmpty) return 0;
  final best = groups.values.reduce((a, b) => a.score >= b.score ? a : b);
  return (best.r ~/ best.count) << 16 |
      (best.g ~/ best.count) << 8 |
      best.b ~/ best.count;
}
