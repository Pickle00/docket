import 'dart:async';
import 'dart:convert';

import 'package:docket/core/errors/app_exceptions.dart';
import 'package:docket/core/network/desk_codec.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/stream_codec.dart';
import 'package:docket/core/services/app_icon_sender.dart';
import 'package:docket/core/services/app_usage_service.dart';
import 'package:docket/core/services/desk_feed.dart';
import 'package:docket/core/services/now_playing_service.dart';
import 'package:docket/core/services/pc_monitor_service.dart';
import 'package:docket/core/services/stream_service.dart';
import 'package:docket/core/services/volume_service.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/core/utils/cover_utils.dart';
import 'package:docket/core/utils/playback_utils.dart';
import 'package:docket/models/app_model/app_model.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/models/lyrics_model/lyrics_model.dart';
import 'package:docket/models/resources_model/resources_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/models/volume_model/volume_model.dart';
import 'package:docket/repositories/desktop_link_repo/desktop_link_repo.dart';
import 'package:docket/repositories/lyrics_repo/lyrics_repo.dart';

/// Sends the song, its lyrics, the PC's usage, its apps, its volume mixer and
/// the OBS stream to the connected phone.
/// Without a connected phone it reads nothing and sends nothing.
class PhoneFeedService implements DeskFeed {
  PhoneFeedService({
    required DesktopLinkRepo link,
    required PcMonitorService monitor,
    required NowPlayingService music,
    required LyricsRepo lyrics,
    required VolumeService volume,
    required AppUsageService appUsage,
    required StreamService stream,
  }) : _link = link,
       _monitor = monitor,
       _music = music,
       _lyrics = lyrics,
       _volume = volume,
       _appUsage = appUsage,
       _obs = stream;

  static const Duration _positionEvery = Duration(seconds: 5);

  /// Leaves room for the rest of the message around its data.
  static const int _maxDataBytes = LinkProtocol.maxTextBytes - 1024;

  static const Duration _silence = Duration(seconds: 1);
  static const Duration _lyricsRetry = Duration(seconds: 30);

  /// A larger difference than this means that somebody moved the position.
  static const int _seekMs = 1500;

  final DesktopLinkRepo _link;
  final PcMonitorService _monitor;
  final NowPlayingService _music;
  final LyricsRepo _lyrics;
  final VolumeService _volume;
  final AppUsageService _appUsage;
  final StreamService _obs;
  late final AppIconSender _icons = AppIconSender(
    apps: _appUsage,
    send: (app, icon) => _emit(DeskUpdate.appIcon(app, icon)),
  );

  final StreamController<DeskUpdate> _updates = StreamController.broadcast();
  StreamSubscription<bool>? _connections;
  StreamSubscription<LinkMessageModel>? _commands;
  StreamSubscription<ResourcesModel>? _resources;
  StreamSubscription<PlayerModel?>? _player;
  StreamSubscription<VolumeModel?>? _mixer;
  StreamSubscription<List<AppUsageModel>>? _apps;
  StreamSubscription<StreamModel?>? _streaming;
  bool _wantsApps = false;
  Timer? _positionTimer;
  Timer? _lyricsTimer;
  Timer? _silenceTimer;

  int _lastId = 0;
  SongModel? _song;
  PlaybackModel? _playback;
  Object? _coverFile;
  bool _askedForLyrics = false;

  @override
  Stream<DeskUpdate> get updates => _updates.stream;

  @override
  void start() {
    _connections ??= _link.status
        .map((status) => status.phase == DesktopLinkPhase.connected)
        .distinct()
        .listen((connected) => connected ? _begin() : unawaited(_end()));
    _commands ??= _link.commands.listen(_onCommand);
  }

  @override
  Future<void> stop() async {
    await _connections?.cancel();
    await _commands?.cancel();
    _connections = null;
    _commands = null;
    await _end();
  }

  @override
  void control(MusicCommand command) => unawaited(_music.control(command));

  @override
  void setLevel(int channel, int level) =>
      unawaited(_volume.setLevel(channel, level));

  @override
  void setMuted(int channel, {required bool muted}) =>
      unawaited(_volume.setMuted(channel, muted: muted));

  @override
  void streamCommand(StreamCommand command) => unawaited(_obs.run(command));

  @override
  void watchApps({required bool watching}) {
    _wantsApps = watching;
    _followApps();
  }

  /// Only while a phone is connected and shows them.
  void _followApps() {
    if (_wantsApps && _player != null) {
      _apps ??= _appUsage.watch().listen((apps) {
        _icons.add(apps.map((app) => app.id));
        _emit(DeskUpdate.apps(apps));
      });
    } else {
      unawaited(_apps?.cancel());
      _apps = null;
    }
  }

  void _onCommand(LinkMessageModel message) {
    final command = MusicCommand.values.asNameMap()[message.data['action']];
    if (command != null) return control(command);
    final watching = decodeWatchApps(message.data);
    if (watching != null) return watchApps(watching: watching);
    final stream = decodeStreamCommand(message.data);
    if (stream != null) return streamCommand(stream);
    switch (decodeVolumeCommand(message.data)) {
      case (:final channel, :final level?, muted: _):
        setLevel(channel, level);
      case (:final channel, level: _, :final muted?):
        setMuted(channel, muted: muted);
      default:
        break;
    }
  }

  /// The players and the monitor report their full state when they start, so
  /// a new connection gets everything without anything being kept for it.
  void _begin() {
    _emit(const DeskUpdate.connection(connected: true));
    // The phone may still show a song from before. Clear it if none is found.
    _silenceTimer = Timer(_silence, () {
      if (_song == null) _emit(const DeskUpdate.song(null));
    });
    _resources ??= _monitor.watch().listen(
      (reading) => _emit(DeskUpdate.resources(reading)),
    );
    _player ??= _music.song.listen(_onPlayer);
    _mixer ??= _volume.watch().listen((volume) {
      _icons.add(volume?.apps.map((app) => app.id) ?? const []);
      _emit(DeskUpdate.volume(volume));
    });
    _followApps();
    _streaming ??= _obs.watch().listen(
      (stream) => _emit(DeskUpdate.stream(stream)),
    );
  }

  Future<void> _end() async {
    if (_player == null) return;
    _emit(const DeskUpdate.connection(connected: false));
    _silenceTimer?.cancel();
    _forgetSong();
    final resources = _resources;
    final player = _player;
    final mixer = _mixer;
    final streaming = _streaming;
    _streaming = null;
    _resources = null;
    _player = null;
    _mixer = null;
    _wantsApps = false;
    _followApps();
    _icons.reset();
    await resources?.cancel();
    await player?.cancel();
    await mixer?.cancel();
    await streaming?.cancel();
  }

  void _forgetSong() {
    _positionTimer?.cancel();
    _lyricsTimer?.cancel();
    _positionTimer = null;
    _song = null;
    _playback = null;
    _coverFile = null;
    _askedForLyrics = false;
  }

  void _onPlayer(PlayerModel? player) {
    if (player == null) {
      if (_song != null) _emit(const DeskUpdate.song(null));
      return _forgetSong();
    }
    final before = _song;
    final isNew = before == null || !_isSameSong(before, player);
    if (isNew) _forgetSong();
    final song = SongModel(
      id: isNew ? ++_lastId : before.id,
      title: player.title,
      artist: player.artist,
      album: player.album,
      durationMs: player.durationMs,
      source: player.source,
    );
    _song = song;
    if (song != before) _emit(DeskUpdate.song(song));
    _updatePlayback(song, player);
    if (isNew || !identical(player.cover, _coverFile)) {
      _coverFile = player.cover;
      unawaited(_sendCover(song, player));
    }
    // The length arrives a moment after the title, and the lookup needs it.
    if (!_askedForLyrics && song.durationMs > 0) {
      _askedForLyrics = true;
      unawaited(_sendLyrics(song));
    }
  }

  bool _isSameSong(SongModel song, PlayerModel player) =>
      song.source == player.source &&
      song.title == player.title &&
      song.artist == player.artist &&
      song.album == player.album;

  // --- Position -------------------------------------------------------------

  void _updatePlayback(SongModel song, PlayerModel player) {
    final now = PlaybackModel(
      songId: song.id,
      positionMs: player.positionMs,
      playing: player.playing,
      at: player.at,
    );
    final before = _playback;
    _playback = now;
    final moved =
        before == null ||
        before.playing != now.playing ||
        (positionAt(before) - positionAt(now)).abs() > _seekMs;
    if (moved) _sendPosition();
  }

  void _sendPosition() {
    final playback = _playback;
    if (playback == null) return;
    _emit(
      DeskUpdate.playback(
        playback.copyWith(positionMs: positionAt(playback), at: appClock()),
      ),
    );
    // A paused song stays where it is, so there is nothing to repeat.
    _positionTimer?.cancel();
    if (playback.playing) _positionTimer = Timer(_positionEvery, _sendPosition);
  }

  // --- Cover and lyrics -----------------------------------------------------

  Future<void> _sendCover(SongModel song, PlayerModel player) async {
    final file = player.cover;
    final prepared = file == null
        ? null
        : await prepareCover(
            file,
            trimSpotifyFrame: song.source == MusicSource.spotify,
          );
    if (_song?.id != song.id || !identical(_coverFile, file)) return;
    _emit(
      DeskUpdate.cover(
        song.id,
        prepared == null
            ? null
            : CoverModel(
                songId: song.id,
                jpeg: prepared.jpeg,
                color: prepared.color,
              ),
      ),
    );
  }

  Future<void> _sendLyrics(SongModel song) async {
    LyricsModel lyrics;
    try {
      lyrics = await _lyrics.find(song);
    } on NetworkException {
      if (_song?.id != song.id) return;
      // Until it works, the song is shown without lyrics.
      lyrics = const LyricsModel(kind: LyricsKind.none);
      _lyricsTimer = Timer(_lyricsRetry, () => unawaited(_sendLyrics(song)));
    }
    if (_song?.id == song.id) _emit(DeskUpdate.lyrics(song.id, lyrics));
  }

  void _emit(DeskUpdate update) {
    _updates.add(update);
    final message = encodeDeskUpdate(update);
    if (message == null) return;
    if (message.image case final image?
        when image.length > LinkProtocol.maxImageBytes) {
      return;
    }
    // The phone closes the connection over a message that is too large.
    if (utf8.encode(jsonEncode(message.data)).length > _maxDataBytes) return;
    _link.send(message.type, message.data);
    if (message.image case final image?) _link.sendImage(image);
  }
}
