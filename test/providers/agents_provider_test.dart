import 'package:flutter_test/flutter_test.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';

class _FlakyApiService extends ValorantApiService {
  int calls = 0;

  @override
  Future<List<Agent>> getAgents() async {
    calls++;
    if (calls == 1) {
      throw const ValorantApiException('Error de red');
    }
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
  test(
    'carga los agentes una sola vez en memoria, maneja estados de carga/error y permite reintentar',
    () async {
      final apiService = _FlakyApiService();
      final provider = AgentsProvider(apiService: apiService);

      await provider.loadAgents();

      expect(provider.isLoading, isFalse);
      expect(provider.hasError, isTrue);
      expect(provider.agents, isEmpty);
      expect(apiService.calls, 1);

      await provider.retry();

      expect(provider.isLoading, isFalse);
      expect(provider.hasError, isFalse);
      expect(provider.agents.length, 2);
      expect(provider.agents.first.displayName, 'Jett');
      expect(apiService.calls, 2);

      await provider.loadAgents();

      expect(apiService.calls, 2);
    },
  );
}
