import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/agent_card.dart';

void main() {
  testWidgets(
    'muestra un respaldo visual limpio cuando el agente no tiene rol ni imagen válida',
    (WidgetTester tester) async {
      const agent = Agent(
        uuid: 'omen-1',
        displayName: 'Omen',
        description: '',
        displayIcon: '   ',
        fullPortrait: null,
        role: null,
        isPlayableCharacter: true,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: const Scaffold(
            body: SizedBox(
              width: 170,
              height: 190,
              child: AgentCard(agent: agent),
            ),
          ),
        ),
      );

      expect(find.text('OMEN'), findsOneWidget);
      expect(find.text('SIN ROL'), findsOneWidget);
      expect(find.text('O'), findsOneWidget);
      expect(find.byType(Image), findsNothing);
    },
  );
}
