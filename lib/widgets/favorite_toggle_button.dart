import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Botón reutilizable para agregar o quitar un agente de favoritos.
class FavoriteToggleButton extends StatelessWidget {
  const FavoriteToggleButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          size: 16,
          color: isFavorite ? AppColors.valorantRed : Colors.white,
        ),
        label: Text(
          isFavorite ? 'QUITAR DE FAVORITOS' : 'AGREGAR A FAVORITOS',
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: isFavorite
              ? AppColors.raisedSurface
              : AppColors.valorantRed,
          foregroundColor: isFavorite ? AppColors.lightText : Colors.white,
          side: isFavorite
              ? const BorderSide(color: AppColors.valorantRed)
              : BorderSide.none,
          padding: const EdgeInsets.symmetric(vertical: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 11,
          ),
        ),
      ),
    );
  }
}
