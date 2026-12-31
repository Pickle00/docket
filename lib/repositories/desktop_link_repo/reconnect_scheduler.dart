import 'dart:async';

import 'package:docket/core/network/link_protocol.dart';
import 'package:docket/core/utils/link_utils.dart';

/// Decides when a waiting PC tries its phone again.
///
/// Hearing the phone is what normally triggers an attempt. The timed retries
/// are a backup, and get slower so that waiting costs next to nothing.
class ReconnectScheduler {
  ReconnectScheduler({
    required LinkTimings timings,
    required void Function() onAttempt,
    required void Function() onNetworkChanged,
  }) : _timings = timings,
       _onAttempt = onAttempt,
       _onNetworkChanged = onNetworkChanged;

  final LinkTimings _timings;
  final void Function() _onAttempt;
  final void Function() _onNetworkChanged;

  Timer? _retry;
  Timer? _environment;
  int _failures = 0;
  DateTime _lastCheck = DateTime.now();
  String? _network;

  bool get isRunning => _environment != null;

  void start() {
    if (isRunning) return;
    _failures = 0;
    _network = null;
    _lastCheck = DateTime.now();
    // Remembered now, so that a Wi-Fi that joins right after Windows started
    // counts as a change.
    unawaited(_readNetwork().then((network) => _network ??= network));
    _environment = Timer.periodic(
      _timings.environmentCheck,
      (_) => unawaited(_checkEnvironment()),
    );
  }

  void stop() {
    _retry?.cancel();
    _environment?.cancel();
    _retry = null;
    _environment = null;
  }

  void attemptFailed() {
    if (!isRunning) return;
    _retry?.cancel();
    _retry = Timer(_timings.retryAfter(_failures), _onAttempt);
    _failures++;
  }

  /// Starts over from a quick first attempt.
  void attemptNow() {
    if (!isRunning) return;
    _retry?.cancel();
    _failures = 0;
    _onAttempt();
  }

  Future<void> _checkEnvironment() async {
    final now = DateTime.now();
    final slept = now.difference(_lastCheck) > _timings.environmentCheck * 2;
    _lastCheck = now;
    final network = await _readNetwork();
    final changed = _network != null && _network != network;
    _network = network;
    if (!isRunning || !(slept || changed)) return;
    _onNetworkChanged();
    attemptNow();
  }

  Future<String> _readNetwork() async => (await localAddresses()).join(',');
}
