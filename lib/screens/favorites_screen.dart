import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/state_feedback_card.dart';

/// Pantalla que muestra los agentes guardados en favoritos y su estado vacío.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(24, 28, 24, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VALORANTDEX',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.lightText,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'FAVORITOS',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: AppColors.lightText,
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Tus agentes guardados en el dispositivo.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: AppColors.mutedText,
                ),
              ),
              SizedBox(height: 16),
              StateFeedbackCard(
                tag: 'SIN FAVORITOS',
                title: 'Aún no guardaste agentes.',
                subtitle: 'Usa el corazón en el detalle de un agente.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
