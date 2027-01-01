import 'dart:convert';

import 'package:docket/core/services/secure_store_service.dart';
import 'package:docket/models/desk_place_model/desk_place_model.dart';

/// Remembers where on the display the phone was left.
class DeskPlaceRepo {
  DeskPlaceRepo({required SecureStoreService store}) : _store = store;

  static const String _key = 'desk_place';

  final SecureStoreService _store;

  Future<DeskPlaceModel> load() async {
    final saved = await _store.read(_key);
    if (saved == null) return const DeskPlaceModel();
    try {
      return DeskPlaceModel.fromJson(jsonDecode(saved) as Map<String, dynamic>);
    } catch (_) {
      // An unreadable place only costs a few swipes. Start at the beginning.
      return const DeskPlaceModel();
    }
  }

  Future<void> save(DeskPlaceModel place) =>
      _store.write(_key, jsonEncode(place.toJson()));
}
