import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/main.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';

/// Servicio simulado para probar el arranque de la aplicación sin red.
class _FakeApiService extends ValorantApiService {
  @override
  Future<List<Agent>> getAgents() async {
    return const [
      Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: 'Agente ágil de Corea del Sur.',
        displayIcon: null,
        fullPortrait: null,
        role: AgentRole(displayName: 'Duelista'),
        isPlayableCharacter: true,
      ),
    ];
  }
}

void main() {
  testWidgets('ValorantDexApp inicia mostrando la pantalla de Inicio', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await tester.pumpWidget(ValorantDexApp(apiService: _FakeApiService()));
    await tester.pumpAndSettle();

    expect(find.text('VALORANTDEX'), findsAtLeastNWidgets(1));
    expect(find.text('TU GUÍA DE AGENTES'), findsOneWidget);
  });
}
