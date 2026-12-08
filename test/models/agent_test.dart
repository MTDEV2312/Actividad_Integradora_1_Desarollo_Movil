import 'package:flutter_test/flutter_test.dart';
import 'package:valorant_dex/models/agent.dart';

void main() {
  test('parsea un agente completo desde JSON con su rol e imagen', () {
    final json = <String, dynamic>{
      'uuid': 'add6443a-41bd-e414-f6ad-e58d267f4e95',
      'displayName': 'Jett',
      'description': 'Agente ágil de Corea del Sur.',
      'displayIcon': 'https://media.valorant-api.com/agents/jett/displayicon.png',
      'fullPortrait':
          'https://media.valorant-api.com/agents/jett/fullportrait.png',
      'isPlayableCharacter': true,
      'role': <String, dynamic>{
        'displayName': 'Duelista',
        'displayIcon':
            'https://media.valorant-api.com/agents/roles/duelist/displayicon.png',
      },
    };

    final agent = Agent.fromJson(json);

    expect(agent.uuid, 'add6443a-41bd-e414-f6ad-e58d267f4e95');
    expect(agent.displayName, 'Jett');
    expect(agent.description, 'Agente ágil de Corea del Sur.');
    expect(
      agent.displayIcon,
      'https://media.valorant-api.com/agents/jett/displayicon.png',
    );
    expect(
      agent.fullPortrait,
      'https://media.valorant-api.com/agents/jett/fullportrait.png',
    );
    expect(agent.isPlayableCharacter, isTrue);
    expect(agent.role, isNotNull);
    expect(agent.role!.displayName, 'Duelista');
    expect(
      agent.role!.displayIcon,
      'https://media.valorant-api.com/agents/roles/duelist/displayicon.png',
    );
  });
}
