import 'dart:async';
import 'dart:typed_data';

import 'package:docket/core/network/link_channel.dart';
import 'package:docket/core/security/link_security.dart';
import 'package:docket/models/link_message_model/link_message_model.dart';

enum PcSessionStage { greeting, committed, comparing, connected, ended }

/// What the phone knows about one incoming connection.
class PcSession {
  PcSession(this.channel) : loginNonce = LinkSecurity.randomBytes(32);

  final LinkChannel channel;
  final Uint8List loginNonce;

  PcSessionStage stage = PcSessionStage.greeting;
  PairRequestModel? request;
  Uint8List? publicKey;
  Uint8List? pairNonce;
  String? pcId;
  String? pcName;
  String? code;
  bool confirmedHere = false;
  bool confirmedThere = false;

  Timer? _deadline;

  bool get isPending =>
      stage != PcSessionStage.connected && stage != PcSessionStage.ended;
  bool get isPairing =>
      stage == PcSessionStage.committed || stage == PcSessionStage.comparing;

  void expireAfter(Duration duration, void Function() onExpired) {
    _deadline?.cancel();
    _deadline = Timer(duration, onExpired);
  }

  void clearDeadline() => _deadline?.cancel();
}
