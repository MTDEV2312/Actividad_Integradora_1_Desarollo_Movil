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
}
