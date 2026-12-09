import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';

void main() {
  test(
    'agrega y elimina UUID de favoritos sin duplicados y recupera los guardados desde shared_preferences tras reiniciar',
    () async {
      SharedPreferences.setMockInitialValues({
        'favorite_agent_uuids': ['uuid-jett', 'uuid-jett'],
      });

      final provider = FavoritesProvider();
      await provider.loadFavorites();

      expect(provider.favoriteUuids, ['uuid-jett']);
      expect(provider.isFavorite('uuid-jett'), isTrue);
      expect(provider.isFavorite('uuid-sage'), isFalse);

      await provider.addFavorite('uuid-jett');
      expect(provider.favoriteUuids, ['uuid-jett']);

      await provider.toggleFavorite('uuid-sage');
      expect(provider.favoriteUuids, ['uuid-jett', 'uuid-sage']);
      expect(provider.isFavorite('uuid-sage'), isTrue);

      final reloaded = FavoritesProvider();
      await reloaded.loadFavorites();
      expect(reloaded.favoriteUuids, ['uuid-jett', 'uuid-sage']);

      await reloaded.removeFavorite('uuid-jett');
      expect(reloaded.favoriteUuids, ['uuid-sage']);
      expect(reloaded.isFavorite('uuid-jett'), isFalse);

      final afterDelete = FavoritesProvider();
      await afterDelete.loadFavorites();
      expect(afterDelete.favoriteUuids, ['uuid-sage']);
    },
  );
}
