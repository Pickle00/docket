/// Constants both sides of the link agree on.
abstract final class LinkProtocol {
  static const int version = 1;
  static const String serviceType = '_docket._tcp';
  static const String path = '/docket';
  static const int defaultPort = 47800;

  static const int maxTextBytes = 256 * 1024;
  static const int maxImageBytes = 1024 * 1024;
  static const int maxMessagesPerSecondFromPc = 20;
  static const int maxMessagesPerSecondFromPhone = 20;

  /// Connections that have not proven who they are yet.
  static const int maxPendingConnections = 4;
  static const int maxPairingAttempts = 5;
  static const int maxNameLength = 40;
}

abstract final class LinkMessageType {
  static const String hello = 'hello';
  static const String auth = 'auth';
  static const String accepted = 'accepted';
  static const String refused = 'refused';
  static const String pairRequest = 'pair_request';
  static const String pairNonce = 'pair_nonce';
  static const String pairReveal = 'pair_reveal';
  static const String pairConfirm = 'pair_confirm';
  static const String pairCancel = 'pair_cancel';
  static const String pairDone = 'pair_done';

  // Only once connected, from the PC.
  static const String song = 'song';
  static const String cover = 'cover';
  static const String lyrics = 'lyrics';
  static const String position = 'position';
  static const String resources = 'resources';
  static const String volume = 'volume';
  static const String apps = 'apps';
  static const String appIcon = 'app_icon';
  static const String stream = 'stream';

  /// A binary message: the picture that the last `cover` announced.
  static const String image = 'image';

  // Only once connected, from the phone.
  static const String command = 'command';

  static const Set<String> display = {
    song, cover, image, lyrics, position, resources, volume, //
    apps, appIcon, stream,
  };

  static const Set<String> known = {
    hello, auth, accepted, refused, pairRequest, //
    pairNonce, pairReveal, pairConfirm, pairCancel, pairDone,
    command, ...display,
  };
}

/// What a `command` can ask besides controlling the song.
abstract final class LinkAction {
  static const String setLevel = 'setLevel';
  static const String setMuted = 'setMuted';

  /// Starts or stops the list of the apps that use the most.
  static const String watchApps = 'watchApps';

  // What OBS can be asked.
  static const String streamScene = 'streamScene';
  static const String streaming = 'streaming';
  static const String recording = 'recording';
  static const String saveClip = 'saveClip';
  static const String streamSource = 'streamSource';
  static const String streamLevel = 'streamLevel';
  static const String streamMuted = 'streamMuted';
}

/// Waiting times. Replaceable so that slow paths can be exercised quickly.
class LinkTimings {
  const LinkTimings({
    this.ping = const Duration(seconds: 5),
    this.connect = const Duration(seconds: 5),
    this.handshake = const Duration(seconds: 10),
    this.pairing = const Duration(minutes: 2),
    this.visibility = const Duration(minutes: 5),
    this.retries = const [
      Duration(seconds: 2),
      Duration(seconds: 5),
      Duration(seconds: 10),
      Duration(seconds: 30),
    ],
    this.slowRetry = const Duration(minutes: 1),
    this.environmentCheck = const Duration(seconds: 10),
  });

  final Duration ping;
  final Duration connect;
  final Duration handshake;
  final Duration pairing;
  final Duration visibility;
  final List<Duration> retries;
  final Duration slowRetry;

  /// How often a waiting PC checks whether it slept or changed network.
  final Duration environmentCheck;

  Duration retryAfter(int failures) =>
      failures < retries.length ? retries[failures] : slowRetry;
}
