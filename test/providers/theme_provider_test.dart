import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valorant_dex/providers/theme_provider.dart';

void main() {
  test(
    'inicia en modo oscuro por defecto, alterna entre claro y oscuro y restaura la preferencia desde shared_preferences tras reiniciar',
    () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});

      final provider = ThemeProvider();
      expect(provider.themeMode, ThemeMode.dark);
      expect(provider.isDarkMode, isTrue);

      await provider.loadTheme();
      expect(provider.themeMode, ThemeMode.dark);
      expect(provider.isDarkMode, isTrue);

      await provider.setDarkMode(false);
      expect(provider.themeMode, ThemeMode.light);
      expect(provider.isDarkMode, isFalse);

      final reloaded = ThemeProvider();
      await reloaded.loadTheme();
      expect(reloaded.themeMode, ThemeMode.light);
      expect(reloaded.isDarkMode, isFalse);

      await reloaded.setDarkMode(true);
      expect(reloaded.themeMode, ThemeMode.dark);
      expect(reloaded.isDarkMode, isTrue);

      final backToDark = ThemeProvider();
      await backToDark.loadTheme();
      expect(backToDark.themeMode, ThemeMode.dark);
      expect(backToDark.isDarkMode, isTrue);
    },
  );
}
