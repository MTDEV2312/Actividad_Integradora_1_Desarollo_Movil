import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/screens/catalog_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';

void main() {
  runApp(const ValorantDexApp());
}

/// Widget raíz de la aplicación ValorantDex.
class ValorantDexApp extends StatelessWidget {
  const ValorantDexApp({super.key, this.apiService});

  final ValorantApiService? apiService;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ValorantDex',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: CatalogScreen(apiService: apiService),
    );
  }
}
