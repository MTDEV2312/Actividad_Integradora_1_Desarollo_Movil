import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/screens/home_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';

class _FakeHomeApiService extends ValorantApiService {
  @override
  Future<List<Agent>> getAgents() async {
    return const [
      Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: 'Ágil, letal y siempre un paso adelante.',
        role: AgentRole(displayName: 'Duelista'),
        abilities: [
          AgentAbility(
            slot: 'Ability1',
            displayName: 'Vendaval',
            description: 'Impulsa a Jett.',
          ),
        ],
        isPlayableCharacter: true,
      ),
      Agent(
        uuid: '569fdd95-4d10-43ab-ca70-79becc718b46',
        displayName: 'Sage',
        description: 'Centinela de China.',
        role: AgentRole(displayName: 'Centinela'),
        isPlayableCharacter: true,
      ),
      Agent(
        uuid: 'eb93336a-449b-9c1b-0a54-a891f7921d69',
        displayName: 'Phoenix',
        description: 'Duelista de Reino Unido.',
        role: AgentRole(displayName: 'Duelista'),
        isPlayableCharacter: true,
      ),
      Agent(
        uuid: '320b2a48-4d9b-a075-30f1-1f93a9b638fa',
        displayName: 'Sova',
        description: 'Rastreador de Rusia.',
        role: AgentRole(displayName: 'Iniciador'),
        isPlayableCharacter: true,
      ),
    ];
  }
}

void main() {
  testWidgets(
    'muestra agente destacado, accesos rápidos y agentes populares reales, y abre el detalle al tocar VER AGENTE o un agente popular',
    (WidgetTester tester) async {
      var openedCatalog = false;
      var openedFavorites = false;

      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) =>
              AgentsProvider(apiService: _FakeHomeApiService())..loadAgents(),
          child: MaterialApp(
            theme: AppTheme.darkTheme,
            home: HomeScreen(
              onOpenCatalog: () => openedCatalog = true,
              onOpenFavorites: () => openedFavorites = true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('VALORANTDEX'), findsOneWidget);
      expect(find.text('TU GUÍA DE AGENTES'), findsOneWidget);
      expect(
        find.text('Explora el protocolo. Encuentra tu próximo main.'),
        findsOneWidget,
      );
      expect(find.text('AGENTE DESTACADO'), findsOneWidget);
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('VER AGENTE  →'), findsOneWidget);

      expect(find.text('AGENTES'), findsOneWidget);
      expect(find.text('Explora el roster'), findsOneWidget);
      expect(find.text('FAVORITOS'), findsOneWidget);
      expect(find.text('Tu selección'), findsOneWidget);

      expect(find.text('AGENTES POPULARES'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('PHOENIX'), findsOneWidget);
      expect(find.text('SOVA'), findsOneWidget);

      await tester.ensureVisible(find.text('Explora el roster'));
      await tester.tap(find.text('Explora el roster'));
      expect(openedCatalog, isTrue);

      await tester.ensureVisible(find.text('Tu selección'));
      await tester.tap(find.text('Tu selección'));
      expect(openedFavorites, isTrue);

      await tester.ensureVisible(find.text('VER AGENTE  →'));
      await tester.tap(find.text('VER AGENTE  →'));
      await tester.pumpAndSettle();

      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('HABILIDADES'), findsOneWidget);

      await tester.tap(find.text('VOLVER'));
      await tester.pumpAndSettle();
      expect(find.text('TU GUÍA DE AGENTES'), findsOneWidget);

      await tester.ensureVisible(find.text('SOVA'));
      await tester.tap(find.text('SOVA'));
      await tester.pumpAndSettle();

      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('INICIADOR'), findsOneWidget);
    },
  );
}
