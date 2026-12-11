import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/screens/catalog_screen.dart';
import 'package:valorant_dex/screens/favorites_screen.dart';
import 'package:valorant_dex/screens/home_screen.dart';
import 'package:valorant_dex/screens/settings_screen.dart';
import 'package:valorant_dex/widgets/tactical_bottom_nav.dart';

/// Contenedor principal con navegación inferior entre Inicio, Agentes, Favoritos y Ajustes.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    if (_currentIndex == index) {
      return;
    }
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            onOpenCatalog: () => _selectTab(1),
            onOpenFavorites: () => _selectTab(2),
          ),
          const CatalogScreen(),
          const FavoritesScreen(),
          const SettingsScreen(),
        ],
      ),
      bottomNavigationBar: TacticalBottomNav(
        currentIndex: _currentIndex,
        onTap: _selectTab,
      ),
    );
  }
}
