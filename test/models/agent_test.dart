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

  test('tolera rol, descripción e imagen nulos al parsear JSON', () {
    final json = <String, dynamic>{
      'uuid': '320b2a48-4d9b-a075-30f1-1f93a9b638fa',
      'displayName': 'Sova',
      'description': null,
      'displayIcon': null,
      'fullPortrait': null,
      'role': null,
      'isPlayableCharacter': true,
    };

    final agent = Agent.fromJson(json);

    expect(agent.uuid, '320b2a48-4d9b-a075-30f1-1f93a9b638fa');
    expect(agent.displayName, 'Sova');
    expect(agent.description, '');
    expect(agent.displayIcon, isNull);
    expect(agent.fullPortrait, isNull);
    expect(agent.role, isNull);
    expect(agent.isPlayableCharacter, isTrue);
  });

  test(
    'parsea la lista de habilidades del agente incluyendo una pasiva sin ícono y tolera abilities nulo',
    () {
      final json = <String, dynamic>{
        'uuid': 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        'displayName': 'Jett',
        'description': 'Agente ágil de Corea del Sur.',
        'isPlayableCharacter': true,
        'abilities': [
          {
            'slot': 'Ability1',
            'displayName': 'Vendaval',
            'description': 'Impulsa a Jett hacia arriba.',
            'displayIcon': 'https://example.com/q.png',
          },
          {
            'slot': 'Passive',
            'displayName': 'Deriva',
            'description': 'Permite planear en el aire.',
            'displayIcon': null,
          },
        ],
      };

      final agent = Agent.fromJson(json);

      expect(agent.abilities.length, 2);
      expect(agent.abilities[0].slot, 'Ability1');
      expect(agent.abilities[0].displayName, 'Vendaval');
      expect(agent.abilities[0].description, 'Impulsa a Jett hacia arriba.');
      expect(agent.abilities[0].displayIcon, 'https://example.com/q.png');
      expect(agent.abilities[1].slot, 'Passive');
      expect(agent.abilities[1].displayName, 'Deriva');
      expect(agent.abilities[1].description, 'Permite planear en el aire.');
      expect(agent.abilities[1].displayIcon, isNull);

      final agentWithoutAbilities = Agent.fromJson(<String, dynamic>{
        'uuid': 'omen-1',
        'displayName': 'Omen',
        'abilities': null,
      });
      expect(agentWithoutAbilities.abilities, isEmpty);
    },
  );
}
