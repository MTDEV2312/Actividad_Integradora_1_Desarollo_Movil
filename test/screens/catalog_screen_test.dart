import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/screens/catalog_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/role_filter_bar.dart';

class _FakeValorantApiService extends ValorantApiService {
  int calls = 0;

  @override
  Future<List<Agent>> getAgents() async {
    calls++;
    return const [
      Agent(
        uuid: 'add6443a-41bd-e414-f6ad-e58d267f4e95',
        displayName: 'Jett',
        description: 'Agente ágil de Corea del Sur.',
        displayIcon: null,
        fullPortrait: null,
        role: AgentRole(displayName: 'Duelista'),
        abilities: [
          AgentAbility(
            slot: 'Ability1',
            displayName: 'Vendaval',
            description: 'Impulsa a Jett.',
            displayIcon: null,
          ),
        ],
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

class _FlakyValorantApiService extends ValorantApiService {
  int _calls = 0;

  @override
  Future<List<Agent>> getAgents() async {
    _calls++;
    if (_calls == 1) {
      throw const ValorantApiException('No se pudo conectar con Valorant-API.');
    }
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

class _EmptyValorantApiService extends ValorantApiService {
  @override
  Future<List<Agent>> getAgents() async => const <Agent>[];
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
      final gridFinder = find.byType(GridView);
      expect(gridFinder, findsOneWidget);
      expect(find.text('JETT'), findsOneWidget);
      expect(
        find.descendant(of: gridFinder, matching: find.text('DUELISTA')),
        findsOneWidget,
      );
      expect(find.text('SAGE'), findsOneWidget);
      expect(
        find.descendant(of: gridFinder, matching: find.text('CENTINELA')),
        findsOneWidget,
      );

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

  testWidgets(
    'muestra el error de conexión con botón REINTENTAR y carga el catálogo al reintentar con éxito',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _FlakyValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ERROR DE CONEXIÓN'), findsOneWidget);
      expect(find.text('No se pudieron cargar los agentes.'), findsOneWidget);
      expect(
        find.text('Comprueba tu conexión e inténtalo de nuevo.'),
        findsOneWidget,
      );
      expect(find.text('REINTENTAR'), findsOneWidget);

      await tester.tap(find.text('REINTENTAR'));
      await tester.pumpAndSettle();

      expect(find.text('JETT'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(GridView),
          matching: find.text('DUELISTA'),
        ),
        findsOneWidget,
      );
      expect(find.text('REINTENTAR'), findsNothing);
    },
  );

  testWidgets(
    'muestra un estado vacío claro cuando la API devuelve una lista sin agentes',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _EmptyValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('SIN RESULTADOS'), findsOneWidget);
      expect(find.text('No se encontraron agentes.'), findsOneWidget);
      expect(
        find.text('No hay agentes disponibles en este momento.'),
        findsOneWidget,
      );
      expect(find.byType(GridView), findsNothing);
    },
  );

  testWidgets(
    'abre el detalle del agente al tocar su tarjeta sin pedir datos de nuevo y vuelve al catálogo al pulsar VOLVER',
    (WidgetTester tester) async {
      final apiService = _FakeValorantApiService();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: apiService),
        ),
      );
      await tester.pumpAndSettle();

      expect(apiService.calls, 1);

      await tester.ensureVisible(find.text('JETT'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('JETT'));
      await tester.pumpAndSettle();

      expect(find.text('VOLVER'), findsOneWidget);
      expect(find.text('HABILIDADES'), findsOneWidget);
      expect(find.text('VENDAVAL'), findsOneWidget);
      expect(apiService.calls, 1);

      await tester.tap(find.text('VOLVER'));
      await tester.pumpAndSettle();

      expect(find.text('AGENTES'), findsOneWidget);
      expect(find.text('VOLVER'), findsNothing);
      expect(apiService.calls, 1);
    },
  );

  testWidgets(
    'muestra error de validación al enviar el buscador vacío o con menos de 2 caracteres sin alterar el catálogo',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _FakeValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();

      expect(find.text('Ingresa un nombre para buscar.'), findsOneWidget);
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'j');
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();

      expect(find.text('Ingresa al menos 2 caracteres.'), findsOneWidget);
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);
    },
  );

  testWidgets(
    'filtra agentes por nombre ignorando mayúsculas y espacios al enviar una búsqueda válida sin nuevas llamadas a la API',
    (WidgetTester tester) async {
      final apiService = _FakeValorantApiService();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: apiService),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), '  je  ');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pump();

      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsNothing);
      expect(apiService.calls, 1);

      await tester.enterText(find.byType(TextFormField), 'SAG');
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();

      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('JETT'), findsNothing);
      expect(apiService.calls, 1);
    },
  );

  testWidgets(
    'muestra estado vacío cuando no hay coincidencias y restaura todos los agentes al limpiar el buscador',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _FakeValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'zzz');
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();

      expect(find.text('SIN RESULTADOS'), findsOneWidget);
      expect(find.text('No se encontraron agentes.'), findsOneWidget);
      expect(
        find.text('Intenta con otro nombre o limpia la búsqueda.'),
        findsOneWidget,
      );
      expect(find.byType(GridView), findsNothing);

      await tester.tap(find.byTooltip('Limpiar búsqueda'));
      await tester.pump();

      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('SIN RESULTADOS'), findsNothing);

      final field = tester.widget<TextFormField>(find.byType(TextFormField));
      expect(field.controller?.text, '');

      await tester.enterText(find.byType(TextFormField), 'j');
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();
      expect(find.text('Ingresa al menos 2 caracteres.'), findsOneWidget);

      await tester.tap(find.byTooltip('Limpiar búsqueda'));
      await tester.pump();
      expect(find.text('Ingresa al menos 2 caracteres.'), findsNothing);
    },
  );

  testWidgets(
    'muestra los chips de rol con TODOS activo por defecto, filtra por rol sin nuevas llamadas a la API y restaura todo al tocar TODOS',
    (WidgetTester tester) async {
      final apiService = _FakeValorantApiService();
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: apiService),
        ),
      );
      await tester.pumpAndSettle();

      final barFinder = find.byType(RoleFilterBar);
      expect(barFinder, findsOneWidget);
      expect(tester.widget<RoleFilterBar>(barFinder).selectedRole, 'TODOS');

      for (final label in const [
        'TODOS',
        'DUELISTA',
        'INICIADOR',
        'CONTROLADOR',
        'CENTINELA',
      ]) {
        expect(
          find.descendant(of: barFinder, matching: find.text(label)),
          findsOneWidget,
        );
      }

      await tester.tap(
        find.descendant(of: barFinder, matching: find.text('DUELISTA')),
      );
      await tester.pump();
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsNothing);
      expect(apiService.calls, 1);

      await tester.tap(
        find.descendant(of: barFinder, matching: find.text('CENTINELA')),
      );
      await tester.pump();
      expect(find.text('SAGE'), findsOneWidget);
      expect(find.text('JETT'), findsNothing);
      expect(apiService.calls, 1);

      await tester.tap(
        find.descendant(of: barFinder, matching: find.text('TODOS')),
      );
      await tester.pump();
      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsOneWidget);
      expect(apiService.calls, 1);
    },
  );

  testWidgets(
    'combina el filtro por rol con la búsqueda por nombre y muestra estado vacío cuando no hay coincidencias',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: CatalogScreen(apiService: _FakeValorantApiService()),
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'je');
      await tester.tap(find.byTooltip('Buscar'));
      await tester.pump();

      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsNothing);

      final barFinder = find.byType(RoleFilterBar);
      await tester.tap(
        find.descendant(of: barFinder, matching: find.text('CENTINELA')),
      );
      await tester.pump();

      expect(find.text('SIN RESULTADOS'), findsOneWidget);
      expect(find.text('No se encontraron agentes.'), findsOneWidget);
      expect(find.byType(GridView), findsNothing);

      await tester.tap(
        find.descendant(of: barFinder, matching: find.text('DUELISTA')),
      );
      await tester.pump();

      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SIN RESULTADOS'), findsNothing);

      await tester.tap(find.byTooltip('Limpiar búsqueda'));
      await tester.pump();

      expect(find.text('JETT'), findsOneWidget);
      expect(find.text('SAGE'), findsNothing);
    },
  );
}
