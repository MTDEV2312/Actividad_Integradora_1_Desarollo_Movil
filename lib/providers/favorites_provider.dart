import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Proveedor encargado de gestionar y persistir los UUID de agentes favoritos.
class FavoritesProvider extends ChangeNotifier {
  static const String storageKey = 'favorite_agent_uuids';

  List<String> _favoriteUuids = <String>[];

  List<String> get favoriteUuids => List<String>.unmodifiable(_favoriteUuids);

  /// Indica si el agente correspondiente al [uuid] está guardado en favoritos.
  bool isFavorite(String uuid) => _favoriteUuids.contains(uuid);

  /// Recupera los favoritos guardados en el dispositivo eliminando duplicados.
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(storageKey) ?? const <String>[];
    final unique = <String>[];
    for (final uuid in stored) {
      if (uuid.isNotEmpty && !unique.contains(uuid)) {
        unique.add(uuid);
      }
    }
    _favoriteUuids = unique;
    notifyListeners();
  }

  /// Agrega el [uuid] a favoritos si aún no existe y persiste el cambio.
  Future<void> addFavorite(String uuid) async {
    if (uuid.isEmpty || _favoriteUuids.contains(uuid)) {
      return;
    }
    _favoriteUuids = <String>[..._favoriteUuids, uuid];
    notifyListeners();
    await _persist();
  }

  /// Elimina el [uuid] de favoritos y actualiza el almacenamiento local.
  Future<void> removeFavorite(String uuid) async {
    if (!_favoriteUuids.contains(uuid)) {
      return;
    }
    _favoriteUuids = _favoriteUuids.where((id) => id != uuid).toList();
    notifyListeners();
    await _persist();
  }

  /// Alterna el estado de favorito del agente indicado por su [uuid].
  Future<void> toggleFavorite(String uuid) async {
    if (isFavorite(uuid)) {
      await removeFavorite(uuid);
    } else {
      await addFavorite(uuid);
    }
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(storageKey, _favoriteUuids);
  }
}
