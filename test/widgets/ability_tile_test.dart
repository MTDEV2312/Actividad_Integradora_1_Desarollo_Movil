import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/ability_tile.dart';

void main() {
  testWidgets(
    'renderiza las etiquetas whitebold, debuffred y teal con estilo sin mostrar etiquetas crudas',
    (WidgetTester tester) async {
      const ability = AgentAbility(
        slot: 'Ability1',
        displayName: 'Sensor Sónico',
        description:
            'EQUIPA un <whitebold>Sensor Sónico</>. Aplica <debuffred>conmoción</> y entra en <teal>sigilo</> con <other>extra</>.',
        displayIcon: null,
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          home: const Scaffold(
            body: AbilityTile(ability: ability),
          ),
        ),
      );

      final richTexts = tester.widgetList<RichText>(find.byType(RichText));
      final descriptionWidget = richTexts.firstWhere(
        (widget) => widget.text.toPlainText().contains('Sensor Sónico'),
      );

      expect(
        descriptionWidget.text.toPlainText(),
        'EQUIPA un Sensor Sónico. Aplica conmoción y entra en sigilo con extra.',
      );

      final spans = <TextSpan>[];
      void collectSpans(InlineSpan span) {
        if (span is TextSpan) {
          spans.add(span);
          span.children?.forEach(collectSpans);
        }
      }

      collectSpans(descriptionWidget.text);

      final whiteBoldSpan = spans.firstWhere((s) => s.text == 'Sensor Sónico');
      expect(whiteBoldSpan.style?.fontWeight, FontWeight.w700);
      expect(whiteBoldSpan.style?.color, AppColors.lightText);

      final debuffSpan = spans.firstWhere((s) => s.text == 'conmoción');
      expect(debuffSpan.style?.fontWeight, FontWeight.w600);
      expect(debuffSpan.style?.color, AppColors.valorantRed);

      final tealSpan = spans.firstWhere((s) => s.text == 'sigilo');
      expect(tealSpan.style?.fontWeight, FontWeight.w600);
      expect(tealSpan.style?.color, AppColors.tealAccent);

      final otherSpan = spans.firstWhere((s) => s.text == 'extra');
      expect(otherSpan.text, 'extra');
    },
  );
}
