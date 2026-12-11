import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Proveedor encargado de gestionar y persistir el tema claro u oscuro global.
class ThemeProvider extends ChangeNotifier {
  static const String storageKey = 'is_dark_mode';

  ThemeMode _themeMode = ThemeMode.dark;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Recupera la preferencia de tema guardada en el dispositivo al iniciar.
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool(storageKey) ?? true;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  /// Actualiza el tema activo y guarda la preferencia localmente.
  Future<void> setDarkMode(bool isDark) async {
    final nextMode = isDark ? ThemeMode.dark : ThemeMode.light;
    if (_themeMode != nextMode) {
      _themeMode = nextMode;
      notifyListeners();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(storageKey, isDark);
  }
}
