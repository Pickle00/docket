/// What the desktop app and its browser extension agree on.
abstract final class ExtensionProtocol {
  static const int port = 47801;
  static const String path = '/docket';

  /// The extension's id is fixed by the key in its manifest.
  static const String origin =
      'chrome-extension://gcbdkkhnkkiaaedmdpnoghncalgohabh';

  static const int wrongKey = 4001;
  static const Duration helloWithin = Duration(seconds: 5);

  /// A cover of 1 MB as base64 text, and a little around it.
  static const int maxMessageLength = 1500 * 1024;
  static const int maxCoverBytes = 1024 * 1024;
  static const int maxPerSecond = 30;
}
