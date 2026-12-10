import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Tarjeta horizontal reutilizable para mostrar y gestionar un agente favorito.
class FavoriteAgentTile extends StatelessWidget {
  const FavoriteAgentTile({
    super.key,
    required this.agent,
    required this.onTap,
    required this.onRemove,
  });

  final Agent agent;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final imageUrl = _resolveImageUrl();
    final roleName = agent.role?.displayName.trim();
    final roleLabel = (roleName != null && roleName.isNotEmpty)
        ? roleName.toUpperCase()
        : 'SIN ROL';

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(9),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Container(
                width: 66,
                height: 74,
                decoration: BoxDecoration(
                  color: AppColors.raisedSurface,
                  borderRadius: BorderRadius.circular(6),
                ),
                clipBehavior: Clip.antiAlias,
                child: imageUrl != null
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) => _buildInitialFallback(),
                      )
                    : _buildInitialFallback(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agent.displayName.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'BarlowCondensed',
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                        color: AppColors.lightText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      roleLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 9,
                        color: AppColors.valorantRed,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'VER DETALLES  →',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 9,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onRemove,
                tooltip: 'Eliminar a ${agent.displayName} de favoritos',
                icon: const Icon(
                  Icons.favorite,
                  color: AppColors.valorantRed,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _resolveImageUrl() {
    final icon = agent.displayIcon?.trim();
    if (icon != null && icon.isNotEmpty) {
      return icon;
    }
    final portrait = agent.fullPortrait?.trim();
    if (portrait != null && portrait.isNotEmpty) {
      return portrait;
    }
    return null;
  }

  Widget _buildInitialFallback() {
    final initial = agent.displayName.isNotEmpty
        ? agent.displayName[0].toUpperCase()
        : '?';
    return Center(
      child: Text(
        initial,
        style: const TextStyle(
          fontFamily: 'BarlowCondensed',
          fontWeight: FontWeight.w700,
          fontSize: 32,
          color: AppColors.valorantRed,
        ),
      ),
    );
  }
}
