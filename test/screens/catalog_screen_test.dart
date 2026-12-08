import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/screens/catalog_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';

class _FakeValorantApiService extends ValorantApiService {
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
      Agent(
        uuid: '569fdd95-4d10-43ab-ca70-79becc718b46',
        displayName: 'Sage',
        description: 'Centinela de China.',
        displayIcon: null,
        fullPortrait: null,
        role: AgentRole(displayName: 'Centinela'),
        isPlayableCharacter: true,
      ),
    ];
  }
}

class _PendingValorantApiService extends ValorantApiService {
  @override
  Future<List<Agent>> getAgents() => Completer<List<Agent>>().future;
}

void main() {
  testWidgets(
    'muestra el encabezado de ValorantDex y una tarjeta por agente con su nombre y rol en grilla de 2 columnas',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _FakeValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('VALORANTDEX'), findsOneWidget);
      expect(find.text('AGENTES'), findsOneWidget);
      expect(
        find.text('Encuentra el agente que se adapta a tu estilo.'),
        findsOneWidget,
      );
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('DUELISTA'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('CENTINELA'), findsOneWidget);

      final gridFinder = find.byType(GridView);
      expect(gridFinder, findsOneWidget);
      final grid = tester.widget<GridView>(gridFinder);
      final delegate =
          grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
      expect(delegate.crossAxisCount, 2);
    },
  );

  testWidgets(
    'muestra el estado de carga táctico con "Cargando agentes..." mientras la petición está en curso',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _PendingValorantApiService()),
        ),
      );
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('CARGANDO'), findsOneWidget);
      expect(find.text('Cargando agentes...'), findsOneWidget);
      expect(
        find.text('La solicitud a la API está en curso.'),
        findsOneWidget,
      );
    },
  );
}
