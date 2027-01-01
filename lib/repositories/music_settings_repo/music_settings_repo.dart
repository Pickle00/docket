import 'dart:async';
import 'dart:convert';

import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/models/music_settings_model/music_settings_model.dart';

/// Remembers which music apps the PC follows, and tells when that changes.
class MusicSettingsRepo {
  MusicSettingsRepo({required SecureStoreService store}) : _store = store;

  static const String _key = 'music_settings';

  final SecureStoreService _store;
  final StreamController<MusicSettingsModel> _changes =
      StreamController.broadcast();

  Future<MusicSettingsModel> load() async {
    final saved = await _store.read(_key);
    if (saved == null) return const MusicSettingsModel();
    try {
      return MusicSettingsModel.fromJson(
        jsonDecode(saved) as Map<String, dynamic>,
      );
    } catch (_) {
      return const MusicSettingsModel();
    }
  }

  Future<void> save(MusicSettingsModel settings) async {
    await _store.write(_key, jsonEncode(settings.toJson()));
    _changes.add(settings);
  }

  /// The settings now, and again after every change.
  Stream<MusicSettingsModel> watch() => Stream.multi((listener) {
    final changes = _changes.stream.listen(listener.addSync);
    listener.onCancel = changes.cancel;
    unawaited(load().then(listener.add, onError: listener.addError));
  });
}
