import 'package:material_ui/material_ui.dart';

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
    final colors = Theme.of(context).colorScheme;
    final actionText = isFavorite
        ? 'Quitar agente de favoritos'
        : 'Agregar agente a favoritos';

    return Semantics(
      button: true,
      toggled: isFavorite,
      label: actionText,
      child: Tooltip(
        message: actionText,
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: onPressed,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              size: 18,
              color: isFavorite ? colors.primary : colors.onPrimary,
            ),
            label: Text(
              isFavorite ? 'QUITAR DE FAVORITOS' : 'AGREGAR A FAVORITOS',
            ),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48),
              backgroundColor:
                  isFavorite ? colors.surfaceContainerHigh : colors.primary,
              foregroundColor: isFavorite ? colors.onSurface : colors.onPrimary,
              side: isFavorite
                  ? BorderSide(color: colors.primary)
                  : BorderSide.none,
              padding: const EdgeInsets.symmetric(vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}