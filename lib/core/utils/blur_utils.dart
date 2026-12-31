import 'dart:typed_data';
import 'dart:ui';

/// A small, blurred copy of a picture. Stretched over a large area it looks
/// like a blur of the whole, and is made once instead of on every frame.
/// [sigma] is measured in pixels of the copy.
Future<Image> blurredCopy(
  Uint8List file, {
  required int width,
  required double sigma,
}) async {
  final codec = await instantiateImageCodec(file, targetWidth: width);
  final Image source;
  try {
    source = (await codec.getNextFrame()).image;
  } finally {
    codec.dispose();
  }
  final recorder = PictureRecorder();
  Canvas(recorder).drawImage(
    source,
    Offset.zero,
    Paint()
      ..imageFilter = ImageFilter.blur(
        sigmaX: sigma,
        sigmaY: sigma,
        tileMode: TileMode.clamp,
      ),
  );
  final picture = recorder.endRecording();
  try {
    return await picture.toImage(source.width, source.height);
  } finally {
    picture.dispose();
    source.dispose();
  }
}
