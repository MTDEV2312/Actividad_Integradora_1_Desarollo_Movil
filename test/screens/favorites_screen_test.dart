import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';
import 'package:valorant_dex/screens/favorites_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';

class _FakeFavoritesApiService extends ValorantApiService {
  @override
  Future<List<Agent>> getAgents() async {
    return const [
      Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: 'Agente ágil de Corea del Sur.',
        role: AgentRole(displayName: 'Duelista'),
        isPlayableCharacter: true,
      ),
      Agent(
        uuid: '569fdd95-4d10-43ab-ca70-79becc718b46',
        displayName: 'Sage',
        description: 'Centinela de China.',
        role: AgentRole(displayName: 'Centinela'),
        isPlayableCharacter: true,
      ),
    ];
  }
}

void main() {
  testWidgets(
    'muestra el encabezado TUS FAVORITOS, contador 00 y estado vacío cuando no hay agentes guardados',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AgentsProvider>(
              create: (_) =>
                  AgentsProvider(apiService: _FakeFavoritesApiService())
                    ..loadAgents(),
            ),
            ChangeNotifierProvider<FavoritesProvider>(
              create: (_) => FavoritesProvider()..loadFavorites(),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const FavoritesScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('VALORANTDEX'), findsOneWidget);
      expect(find.text('TUS FAVORITOS'), findsOneWidget);
      expect(find.text('Tu selección personal de agentes.'), findsOneWidget);
      expect(find.text('00'), findsOneWidget);
      expect(find.text('AGENTES GUARDADOS'), findsOneWidget);
      expect(find.text('SIN FAVORITOS'), findsOneWidget);
      expect(find.text('Aún no guardaste agentes.'), findsOneWidget);
    },
  );

  testWidgets(
    'muestra los agentes favoritos en orden de guardado con contador táctico, abre el detalle al tocar una tarjeta y elimina de la lista y persistencia al tocar el corazón',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({
        'favorite_agent_uuids': [
          '569fdd95-4d10-43ab-ca70-79becc718b46',
          'add6443a-41bd-e414-f6ad-e58d267f4e95',
        ],
      });

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<AgentsProvider>(
              create: (_) =>
                  AgentsProvider(apiService: _FakeFavoritesApiService())
                    ..loadAgents(),
            ),
            ChangeNotifierProvider<FavoritesProvider>(
              create: (_) => FavoritesProvider()..loadFavorites(),
            ),
          ],
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: const FavoritesScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('02'), findsOneWidget);
      expect(find.text('SIN FAVORITOS'), findsNothing);
      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('VER DETALLES  →'), findsNWidgets(2));

      expect(
        tester.getTopLeft(find.text('SAGE')).dy <
            tester.getTopLeft(find.text('JETT')).dy,
        isTrue,
      );

      await tester.tap(find.text('SAGE'));
      await tester.pumpAndSettle();

      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('QUITAR DE FAVORITOS'), findsOneWidget);

      await tester.tap(find.text('VOLVER'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Eliminar a Sage de favoritos'));
      await tester.pumpAndSettle();

      expect(find.text('01'), findsOneWidget);
      expect(find.text('SAGE'), findsNothing);
      expect(find.text('JETT'), findsOneWidget);

      final reloaded = FavoritesProvider();
      await reloaded.loadFavorites();
      expect(reloaded.favoriteUuids, ['add6443a-41bd-e414-f6ad-e58d267f4e95']);

      await tester.tap(find.byTooltip('Eliminar a Jett de favoritos'));
      await tester.pumpAndSettle();

      expect(find.text('00'), findsOneWidget);
      expect(find.text('SIN FAVORITOS'), findsOneWidget);
      expect(find.text('Aún no guardaste agentes.'), findsOneWidget);
    },
  );
}
