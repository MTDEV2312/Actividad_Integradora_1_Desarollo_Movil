import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/providers/theme_provider.dart';
import 'package:valorant_dex/screens/settings_screen.dart';
import 'package:valorant_dex/utils/app_theme.dart';

void main() {
  testWidgets(
    'muestra la tarjeta APARIENCIA con el interruptor Tema oscuro activado por defecto y actualiza ThemeProvider al pulsarlo',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final themeProvider = ThemeProvider();
      await themeProvider.loadTheme();

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
          child: Consumer<ThemeProvider>(
            builder: (context, provider, _) => MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: provider.themeMode,
              home: const SettingsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('VALORANTDEX'), findsOneWidget);
      expect(find.text('CONFIGURACIÓN'), findsOneWidget);
      expect(find.text('Personaliza tu experiencia.'), findsOneWidget);
      expect(find.text('APARIENCIA'), findsOneWidget);
      expect(find.text('Tema oscuro'), findsOneWidget);
      expect(
        find.text('Recomendado para la experiencia VALORANT'),
        findsOneWidget,
      );
      expect(
        find.text(
          'La preferencia se guarda en el dispositivo y se restaura al abrir la app.',
        ),
        findsOneWidget,
      );
      expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(themeProvider.isDarkMode, isFalse);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      expect(themeProvider.isDarkMode, isTrue);
      expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    },
  );

  testWidgets(
    'muestra la sección ACERCA DE con nombre, descripción, fuente valorant-api.com y versión 1.0.0',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final themeProvider = ThemeProvider();
      await themeProvider.loadTheme();

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
          child: Consumer<ThemeProvider>(
            builder: (context, provider, _) => MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: provider.themeMode,
              home: const SettingsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ACERCA DE'), findsOneWidget);
      expect(find.text('ValorantDex'), findsOneWidget);
      expect(
        find.text('Enciclopedia no oficial de agentes de VALORANT.'),
        findsOneWidget,
      );
      expect(
        find.text('Datos proporcionados por valorant-api.com'),
        findsOneWidget,
      );
      expect(find.text('Versión 1.0.0'), findsOneWidget);
    },
  );

  testWidgets(
    'muestra la tarjeta PREFERENCIAS LOCALES con estilo adaptable en tema oscuro y tema claro',
    (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final themeProvider = ThemeProvider();
      await themeProvider.loadTheme();

      await tester.pumpWidget(
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
          child: Consumer<ThemeProvider>(
            builder: (context, provider, _) => MaterialApp(
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: provider.themeMode,
              home: const SettingsScreen(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      const bodyText =
          'Tema y agentes favoritos permanecen guardados aunque cierres la aplicación.';
      expect(find.text('PREFERENCIAS LOCALES'), findsOneWidget);
      expect(find.text(bodyText), findsOneWidget);

      final darkCard = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('PREFERENCIAS LOCALES'),
              matching: find.byType(Container),
            )
            .first,
      );
      expect((darkCard.decoration! as BoxDecoration).color, AppColors.surface);
      expect(
        tester.widget<Text>(find.text(bodyText)).style?.color,
        AppColors.mutedText,
      );

      await tester.tap(find.byType(Switch));
      await tester.pumpAndSettle();

      final lightCard = tester.widget<Container>(
        find
            .ancestor(
              of: find.text('PREFERENCIAS LOCALES'),
              matching: find.byType(Container),
            )
            .first,
      );
      expect(
        (lightCard.decoration! as BoxDecoration).color,
        AppColors.lightSurface,
      );
      expect(
        tester.widget<Text>(find.text(bodyText)).style?.color,
        AppColors.lightMutedText,
      );
    },
  );
}
