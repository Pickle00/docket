import 'dart:async';
import 'dart:convert';

import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/models/obs_settings_model/obs_settings_model.dart';

/// Keeps the OBS password and the looks of its scenes, and tells when they
/// change.
class ObsSettingsRepo {
  ObsSettingsRepo({required SecureStoreService store}) : _store = store;

  static const String _key = 'obs_settings';

  final SecureStoreService _store;
  final StreamController<ObsSettingsModel> _changes =
      StreamController.broadcast();

  Future<ObsSettingsModel> load() async {
    final saved = await _store.read(_key);
    if (saved == null) return const ObsSettingsModel();
    try {
      return ObsSettingsModel.fromJson(
        jsonDecode(saved) as Map<String, dynamic>,
      );
    } catch (_) {
      return const ObsSettingsModel();
    }
  }

  Future<void> save(ObsSettingsModel settings) async {
    await _store.write(_key, jsonEncode(settings.toJson()));
    _changes.add(settings);
  }

  /// The settings now, and again after every change.
  Stream<ObsSettingsModel> watch() => Stream.multi((listener) {
    final changes = _changes.stream.listen(listener.addSync);
    listener.onCancel = changes.cancel;
    unawaited(load().then(listener.add, onError: listener.addError));
  });
}
