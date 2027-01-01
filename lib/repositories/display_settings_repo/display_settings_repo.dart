import 'dart:convert';

import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/models/display_settings_model/display_settings_model.dart';

/// Remembers how the phone shows the display.
class DisplaySettingsRepo {
  DisplaySettingsRepo({required SecureStoreService store}) : _store = store;

  static const String _key = 'display_settings';

  final SecureStoreService _store;

  Future<DisplaySettingsModel> load() async {
    final saved = await _store.read(_key);
    if (saved == null) return const DisplaySettingsModel();
    try {
      return DisplaySettingsModel.fromJson(
        jsonDecode(saved) as Map<String, dynamic>,
      );
    } catch (_) {
      // Unreadable settings are only a matter of looks. Start over.
      return const DisplaySettingsModel();
    }
  }

  Future<void> save(DisplaySettingsModel settings) =>
      _store.write(_key, jsonEncode(settings.toJson()));
}
