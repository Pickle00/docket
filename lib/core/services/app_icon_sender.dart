import 'dart:async';

import 'package:docket/core/services/app_usage_service.dart';
import 'package:docket/core/utils/app_icon_utils.dart';
import 'package:docket/models/app_model/app_model.dart';

/// Passes on each app's icon once per connection, one at a time, because the
/// phone closes a connection that sends too much at once.
class AppIconSender {
  AppIconSender({
    required AppUsageService apps,
    required void Function(int app, AppIconModel icon) send,
  }) : _apps = apps,
       _send = send;

  static const Duration _gap = Duration(milliseconds: 150);

  final AppUsageService _apps;
  final void Function(int app, AppIconModel icon) _send;

  final Set<int> _seen = {};
  final List<int> _waiting = [];
  Timer? _timer;

  /// Goes up with every new connection, so that a slow icon cannot follow one.
  int _connection = 0;
  bool _busy = false;

  void add(Iterable<int> apps) {
    for (final app in apps) {
      if (_seen.add(app)) _waiting.add(app);
    }
    if (!_busy) unawaited(_next());
  }

  void reset() {
    _connection++;
    _timer?.cancel();
    _busy = false;
    _seen.clear();
    _waiting.clear();
  }

  Future<void> _next() async {
    if (_waiting.isEmpty) return;
    _busy = true;
    final connection = _connection;
    final app = _waiting.removeAt(0);
    final png = await _apps.icon(app);
    final color = png == null ? null : await iconColor(png);
    if (connection != _connection) return;
    if (png != null && color != null) {
      _send(app, AppIconModel(png: png, color: color));
    }
    _timer = Timer(_gap, () {
      _busy = false;
      unawaited(_next());
    });
  }
}
