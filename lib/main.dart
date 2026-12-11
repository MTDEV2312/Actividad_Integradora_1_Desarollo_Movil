import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';
import 'package:valorant_dex/providers/theme_provider.dart';
import 'package:valorant_dex/screens/main_shell_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';

void main() {
  runApp(const ValorantDexApp());
}

/// Widget raíz de la aplicación ValorantDex con estado global compartido.
class ValorantDexApp extends StatelessWidget {
  const ValorantDexApp({super.key, this.apiService});

  final ValorantApiService? apiService;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AgentsProvider>(
          create: (_) => AgentsProvider(apiService: apiService)..loadAgents(),
        ),
        ChangeNotifierProvider<FavoritesProvider>(
          create: (_) => FavoritesProvider()..loadFavorites(),
        ),
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider()..loadTheme(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'ValorantDex',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const MainShellScreen(),
          );
        },
      ),
    );
  }
}
