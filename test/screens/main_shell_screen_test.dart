import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/main.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/tactical_bottom_nav.dart';

class _ShellFakeApiService extends ValorantApiService {
  int calls = 0;

  @override
  Future<List<Agent>> getAgents() async {
    calls++;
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
    'navega entre INICIO, AGENTES y FAVORITOS desde accesos rápidos y barra inferior sin repetir peticiones a la API',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final apiService = _ShellFakeApiService();

      await tester.pumpWidget(ValorantDexApp(apiService: apiService));
      await tester.pumpAndSettle();

      final navFinder = find.byType(TacticalBottomNav);
      expect(navFinder, findsOneWidget);
      expect(
        tester.widget<TacticalBottomNav>(navFinder).currentIndex,
        0,
      );
      expect(find.text('TU GUÍA DE AGENTES'), findsOneWidget);
      expect(apiService.calls, 1);

      await tester.ensureVisible(find.text('Explora el roster'));
      await tester.tap(find.text('Explora el roster'));
      await tester.pumpAndSettle();

      expect(
        tester.widget<TacticalBottomNav>(navFinder).currentIndex,
        1,
      );
      expect(
        find.text('Encuentra el agente que se adapta a tu estilo.'),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(GridView),
          matching: find.text('JETT'),
        ),
        findsOneWidget,
      );
      expect(apiService.calls, 1);

      await tester.tap(
        find.descendant(of: navFinder, matching: find.text('FAVORITOS')),
      );
      await tester.pumpAndSettle();

      expect(
        tester.widget<TacticalBottomNav>(navFinder).currentIndex,
        2,
      );
      expect(find.text('SIN FAVORITOS'), findsOneWidget);
      expect(find.text('Aún no guardaste agentes.'), findsOneWidget);
      expect(apiService.calls, 1);

      await tester.tap(
        find.descendant(of: navFinder, matching: find.text('INICIO')),
      );
      await tester.pumpAndSettle();

      expect(
        tester.widget<TacticalBottomNav>(navFinder).currentIndex,
        0,
      );
      expect(find.text('TU GUÍA DE AGENTES'), findsOneWidget);
      expect(apiService.calls, 1);
    },
  );

  testWidgets(
    'abre AJUSTES desde la barra inferior, cambia el tema global a claro en MaterialApp y aplica colores del tema claro en las pantallas',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      await tester.pumpWidget(ValorantDexApp(apiService: _ShellFakeApiService()));
      await tester.pumpAndSettle();

      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.dark,
      );

      final navFinder = find.byType(TacticalBottomNav);
      await tester.tap(
        find.descendant(of: navFinder, matching: find.text('AJUSTES')),
      );
      await tester.pumpAndSettle();

      expect(tester.widget<TacticalBottomNav>(navFinder).currentIndex, 3);
      expect(find.text('CONFIGURACIÓN'), findsOneWidget);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.light,
      );

      await tester.tap(
        find.descendant(of: navFinder, matching: find.text('INICIO')),
      );
      await tester.pumpAndSettle();

      expect(
        Theme.of(tester.element(find.text('TU GUÍA DE AGENTES'))).brightness,
        Brightness.light,
      );
      expect(
        tester.widget<Text>(find.text('TU GUÍA DE AGENTES')).style?.color,
        AppColors.darkText,
      );

      await tester.pumpWidget(
        ValorantDexApp(
          key: const ValueKey('restarted'),
          apiService: _ShellFakeApiService(),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
        ThemeMode.light,
      );
    },
  );
}
