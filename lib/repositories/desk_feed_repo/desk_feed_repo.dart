import 'dart:async';

import 'package:docket/core/network/desk_codec.dart';
import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/services/desk_feed.dart';
import 'package:docket/core/utils/app_clock.dart';
import 'package:docket/models/desk_model.dart';
import 'package:docket/models/link_message_model.dart';
import 'package:docket/models/link_status_model.dart';
import 'package:docket/models/song_model.dart';
import 'package:docket/repositories/phone_link_repo/phone_link_repo.dart';

/// The phone's display content, as the connected PC sends it.
class DeskFeedRepo implements DeskFeed {
  DeskFeedRepo({required PhoneLinkRepo link}) : _link = link;

  /// Faster than this, the PC would close the connection.
  static const Duration _commandGap = Duration(milliseconds: 250);

  final PhoneLinkRepo _link;
  final StreamController<DeskUpdate> _updates = StreamController.broadcast();
  StreamSubscription<LinkMessageModel>? _messages;
  StreamSubscription<bool>? _connections;
  DeskDecoder _decoder = DeskDecoder();
  Duration? _lastCommand;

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
          _updates.add(DeskUpdate.connection(connected: connected));
        });
  }

  @override
  Future<void> stop() async {
    await _messages?.cancel();
    await _connections?.cancel();
    _messages = null;
    _connections = null;
  }

  @override
  void control(MusicCommand command) {
    final now = appClock();
    if (_lastCommand case final last? when now - last < _commandGap) return;
    _lastCommand = now;
    _link.send(LinkMessageType.command, {'action': command.name});
  }

  void _onMessage(LinkMessageModel message) {
    final update = _decoder.decode(message);
    if (update != null) _updates.add(update);
  }
}
