import 'dart:async';
import 'dart:typed_data';

import 'package:docket/core/network/link_channel.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';

enum PhoneSessionStage {
  greeting,
  loggingIn,
  committed,
  comparing,
  connected,
  ended,
}

/// What the PC knows about its one connection to a phone.
class PhoneSession {
  PhoneSession({
    required this.channel,
    required this.host,
    required this.port,
    required this.mayPair,
  });

  final LinkChannel channel;
  final String host;
  final int port;

  /// False while reconnecting, when only a login makes sense.
  final bool mayPair;

  PhoneSessionStage stage = PhoneSessionStage.greeting;
  HelloModel? hello;
  Uint8List? pairNonce;
  String? code;
  bool confirmedHere = false;

  Timer? _deadline;

  void expireAfter(Duration duration, void Function() onExpired) {
    _deadline?.cancel();
    _deadline = Timer(duration, onExpired);
  }

  void clearDeadline() => _deadline?.cancel();
}
