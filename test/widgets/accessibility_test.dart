import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/models/agent_role.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/agent_card.dart';
import 'package:valorant_dex/widgets/favorite_toggle_button.dart';
import 'package:valorant_dex/widgets/role_filter_bar.dart';
import 'package:valorant_dex/widgets/tactical_bottom_nav.dart';

void main() {
  testWidgets('AgentCard expone etiqueta Semantics con nombre y rol', (
    WidgetTester tester,
  ) async {
    final handle = tester.ensureSemantics();
    const agent = Agent(
      uuid: 'jett-1',
      displayName: 'Jett',
      description: 'Agente ágil',
      displayIcon: null,
      fullPortrait: null,
     role: AgentRole(displayName: 'Duelista'),
      isPlayableCharacter: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: SizedBox(
            width: 170,
            height: 190,
            child: AgentCard(agent: agent, onTap: () {}),
          ),
        ),
      ),
    );

    expect(
      find.bySemanticsLabel(RegExp('Agente Jett, rol DUELISTA')),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('FavoriteToggleButton mantiene altura táctil mínima y Semantics', (
    WidgetTester tester,
  ) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: FavoriteToggleButton(isFavorite: true, onPressed: () {}),
        ),
      ),
    );

    final size = tester.getSize(find.byType(ElevatedButton));
    expect(size.height, greaterThanOrEqualTo(48));
    expect(
      find.bySemanticsLabel(RegExp('Quitar agente de favoritos')),
      findsOneWidget,
    );
    handle.dispose();
  });

  testWidgets('RoleFilterBar y TacticalBottomNav exponen Semantics de selección', (
    WidgetTester tester,
  ) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: RoleFilterBar(
            selectedRole: 'DUELISTA',
            onSelected: (_) {},
          ),
          bottomNavigationBar: TacticalBottomNav(
            currentIndex: 1,
            onTap: (_) {},
          ),
        ),
      ),
    );

    expect(
      find.bySemanticsLabel(RegExp('Filtrar por rol DUELISTA')),
      findsOneWidget,
    );
    expect(
      find.bySemanticsLabel(RegExp('Pestaña AGENTES')),
      findsOneWidget,
    );
    handle.dispose();
  });
}