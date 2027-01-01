import 'dart:async';

import 'package:docket/core/network/desk_codec.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/network/stream_codec.dart';
import 'package:docket/core/services/desk_feed.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/desk_model/desk_model.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';
import 'package:docket/models/link_status_model/link_status_model.dart';
import 'package:docket/models/song_model/song_model.dart';
import 'package:docket/models/stream_model/stream_model.dart';
import 'package:docket/repositories/phone_link_repo/phone_link_repo.dart';

/// The phone's display content, as the connected PC sends it.
class DeskFeedRepo implements DeskFeed {
  DeskFeedRepo({required PhoneLinkRepo link}) : _link = link;

  /// Faster than these together, the PC would close the connection.
  static const Duration _commandGap = Duration(milliseconds: 250);
  static const Duration _volumeGap = Duration(milliseconds: 100);

  final PhoneLinkRepo _link;
  final StreamController<DeskUpdate> _updates = StreamController.broadcast();
  StreamSubscription<LinkMessageModel>? _messages;
  StreamSubscription<bool>? _connections;
  DeskDecoder _decoder = DeskDecoder();
  Duration? _lastCommand;
  bool _watchingApps = false;

  /// Volume changes waiting their turn, only the newest of each kind.
  final Map<(int, String), Map<String, dynamic>> _changes = {};
  Timer? _changeTimer;

  @override
  Stream<DeskUpdate> get updates => _updates.stream;

  @override
  void start() {
    _messages ??= _link.display.listen(_onMessage);
    _connections ??= _link.status
        .map((status) => status.phase == PhoneLinkPhase.connected)
        .distinct()
        .listen((connected) {
          _decoder = DeskDecoder();
          // What was asked of the last connection is out of date.
          _changes.clear();
          _updates.add(DeskUpdate.connection(connected: connected));
          // A new connection does not know what is on screen.
          if (connected && _watchingApps) _sendWatch();
        });
  }

  @override
  Future<void> stop() async {
    await _messages?.cancel();
    await _connections?.cancel();
    _messages = null;
    _connections = null;
    _changes.clear();
    _changeTimer?.cancel();
  }

  @override
  void control(MusicCommand command) {
    final now = appClock();
    if (_lastCommand case final last? when now - last < _commandGap) return;
    _lastCommand = now;
    _link.send(LinkMessageType.command, {'action': command.name});
  }

  @override
  void setLevel(int channel, int level) => _change(channel, {
    'action': LinkAction.setLevel,
    'channel': channel,
    'level': level,
  });

  @override
  void setMuted(int channel, {required bool muted}) => _change(channel, {
    'action': LinkAction.setMuted,
    'channel': channel,
    'muted': muted,
  });

  /// Shares the queue of the volume changes, which keeps them from coming
  /// faster than the PC takes them.
  @override
  void streamCommand(StreamCommand command) {
    final data = encodeStreamCommand(command);
    _change(data['id'] as int? ?? 0, data);
  }

  @override
  void watchApps({required bool watching}) {
    if (watching == _watchingApps) return;
    _watchingApps = watching;
    _sendWatch();
  }

  void _sendWatch() => _link.send(LinkMessageType.command, {
    'action': LinkAction.watchApps,
    'on': _watchingApps,
  });

  /// A dragged bar changes far more often than may be sent. The first change
  /// goes at once, and later ones replace each other until their turn.
  void _change(int channel, Map<String, dynamic> data) {
    final key = (channel, data['action'] as String);
    // Back of the queue, so that a level and a mute keep the order asked.
    _changes
      ..remove(key)
      ..[key] = data;
    if (_changeTimer?.isActive != true) _sendChange();
  }

  void _sendChange() {
    if (_changes.isEmpty) return;
    final data = _changes.remove(_changes.keys.first)!;
    _link.send(LinkMessageType.command, data);
    _changeTimer = Timer(_volumeGap, _sendChange);
  }

  void _onMessage(LinkMessageModel message) {
    final update = _decoder.decode(message);
    if (update != null) _updates.add(update);
  }
}
