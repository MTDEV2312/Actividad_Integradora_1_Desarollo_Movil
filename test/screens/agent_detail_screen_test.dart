import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';
import 'package:valorant_dex/screens/agent_detail_screen.dart';
import 'package:valorant_dex/utils/app_theme.dart';

void main() {
  testWidgets(
    'muestra nombre, rol, descripción, habilidades mapeadas por tecla y respaldos seguros cuando faltan retrato, rol o íconos',
    (WidgetTester tester) async {
      const agent = Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: '',
        displayIcon: null,
        fullPortrait: null,
        role: null,
        abilities: [
          AgentAbility(
            slot: 'Ability1',
            displayName: 'Vendaval',
            description: 'Impulsa a Jett.',
            displayIcon: null,
          ),
          AgentAbility(
            slot: 'Ability2',
            displayName: 'Impulso ascendente',
            description: 'Salta alto.',
            displayIcon: null,
          ),
          AgentAbility(
            slot: 'Grenade',
            displayName: 'Nube explosiva',
            description: 'Lanza humo.',
            displayIcon: null,
          ),
          AgentAbility(
            slot: 'Ultimate',
            displayName: 'Cuchillas voladoras',
            description: 'Lanza cuchillas.',
            displayIcon: null,
          ),
          AgentAbility(
            slot: 'Passive',
            displayName: 'Deriva',
            description: 'Planea al caer.',
            displayIcon: null,
          ),
        ],
        isPlayableCharacter: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: const AgentDetailScreen(agent: agent),
        ),
      );

      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('JETT'), findsNWidgets(2));
      expect(find.text('SIN ROL'), findsOneWidget);
      expect(find.text('Sin descripción disponible.'), findsOneWidget);
      expect(find.text('HABILIDADES'), findsOneWidget);

      expect(find.text('Q'), findsAtLeastNWidgets(1));
      expect(find.text('E'), findsAtLeastNWidgets(1));
      expect(find.text('C'), findsAtLeastNWidgets(1));
      expect(find.text('X'), findsAtLeastNWidgets(1));
      expect(find.text('P'), findsAtLeastNWidgets(1));

      expect(find.text('VENDAVAL'), findsOneWidget);
      expect(find.text('IMPULSO ASCENDENTE'), findsOneWidget);
      expect(find.text('NUBE EXPLOSIVA'), findsOneWidget);
      expect(find.text('CUCHILLAS VOLADORAS'), findsOneWidget);
      expect(find.text('DERIVA'), findsOneWidget);

      expect(find.text('Impulsa a Jett.'), findsOneWidget);
      expect(find.text('Planea al caer.'), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    },
  );

  testWidgets(
    'alterna entre AGREGAR A FAVORITOS y QUITAR DE FAVORITOS desde el botón inferior y el corazón superior sincronizado con FavoritesProvider',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final favorites = FavoritesProvider();
      await favorites.loadFavorites();

      const agent = Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: 'Agente ágil de Corea del Sur.',
        isPlayableCharacter: true,
      );

      await tester.pumpWidget(
        ChangeNotifierProvider<FavoritesProvider>.value(
          value: favorites,
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const AgentDetailScreen(agent: agent),
          ),
        ),
      );

      expect(find.text('AGREGAR A FAVORITOS'), findsOneWidget);
      expect(find.text('QUITAR DE FAVORITOS'), findsNothing);
      expect(find.byTooltip('Agregar a favoritos'), findsOneWidget);

      await tester.ensureVisible(find.text('AGREGAR A FAVORITOS'));
      await tester.tap(find.text('AGREGAR A FAVORITOS'));
      await tester.pumpAndSettle();

      expect(favorites.isFavorite(agent.uuid), isTrue);
      expect(favorites.favoriteUuids.length, 1);
      expect(find.text('QUITAR DE FAVORITOS'), findsOneWidget);
      expect(find.text('AGREGAR A FAVORITOS'), findsNothing);
      expect(find.byTooltip('Quitar de favoritos'), findsOneWidget);

      await tester.ensureVisible(find.byTooltip('Quitar de favoritos'));
      await tester.tap(find.byTooltip('Quitar de favoritos'));
      await tester.pumpAndSettle();

      expect(favorites.isFavorite(agent.uuid), isFalse);
      expect(favorites.favoriteUuids, isEmpty);
      expect(find.text('AGREGAR A FAVORITOS'), findsOneWidget);
      expect(find.byTooltip('Agregar a favoritos'), findsOneWidget);
    },
  );
}
