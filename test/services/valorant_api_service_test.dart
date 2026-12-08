import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';

void main() {
  test(
    'devuelve la lista de agentes jugables en español cuando la API responde 200',
    () async {
      Uri? requestedUri;
      final mockClient = MockClient((request) async {
        requestedUri = request.url;
        final payload = <String, dynamic>{
          'status': 200,
          'data': [
            {
              'uuid': 'add6443a-41bd-e414-f6ad-e58d267f4e95',
              'displayName': 'Jett',
              'description': 'Agente ágil de Corea del Sur.',
              'displayIcon': 'https://example.com/jett-icon.png',
              'fullPortrait': 'https://example.com/jett-portrait.png',
              'isPlayableCharacter': true,
              'role': {
                'displayName': 'Duelista',
                'displayIcon': 'https://example.com/duelist.png',
              },
            },
            {
              'uuid': '569fdd95-4d10-43ab-ca70-79becc718b46',
              'displayName': 'Sage',
              'description': 'Centinela de China.',
              'displayIcon': 'https://example.com/sage-icon.png',
              'fullPortrait': 'https://example.com/sage-portrait.png',
              'isPlayableCharacter': true,
              'role': {
                'displayName': 'Centinela',
                'displayIcon': 'https://example.com/sentinel.png',
              },
            },
          ],
        };
        return http.Response.bytes(
          utf8.encode(jsonEncode(payload)),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final service = ValorantApiService(client: mockClient);
      final agents = await service.getAgents();

      expect(
        requestedUri,
        Uri.parse(
          'https://valorant-api.com/v1/agents?language=es-MX&isPlayableCharacter=true',
        ),
      );
      expect(agents.length, 2);
      expect(agents[0].displayName, 'Jett');
      expect(agents[0].role?.displayName, 'Duelista');
      expect(agents[1].displayName, 'Sage');
      expect(agents[1].role?.displayName, 'Centinela');
    },
  );

  test(
    'lanza una excepción cuando la API responde con un código HTTP distinto de 200',
    () async {
      final mockClient = MockClient(
        (_) async => http.Response('{"status": 500}', 500),
      );

      final service = ValorantApiService(client: mockClient);

      await expectLater(
        service.getAgents(),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('500'),
          ),
        ),
      );
    },
  );

  test(
    'lanza una excepción controlada ante errores de red, timeout o JSON inesperado',
    () async {
      final networkErrorService = ValorantApiService(
        client: MockClient((_) async => throw http.ClientException('Sin red')),
      );
      await expectLater(
        networkErrorService.getAgents(),
        throwsA(isA<ValorantApiException>()),
      );

      final timeoutService = ValorantApiService(
        client: MockClient((_) async => throw TimeoutException('Timeout')),
      );
      await expectLater(
        timeoutService.getAgents(),
        throwsA(isA<ValorantApiException>()),
      );

      final malformedJsonService = ValorantApiService(
        client: MockClient((_) async => http.Response('{invalido', 200)),
      );
      await expectLater(
        malformedJsonService.getAgents(),
        throwsA(isA<ValorantApiException>()),
      );

      final unexpectedShapeService = ValorantApiService(
        client: MockClient(
          (_) async => http.Response('{"status": 200, "data": "no-es-lista"}', 200),
        ),
      );
      await expectLater(
        unexpectedShapeService.getAgents(),
        throwsA(isA<ValorantApiException>()),
      );
    },
  );
}
