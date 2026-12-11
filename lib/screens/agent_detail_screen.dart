import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';
import 'package:valorant_dex/widgets/ability_tile.dart';
import 'package:valorant_dex/widgets/favorite_toggle_button.dart';

/// Pantalla de detalle que muestra retrato, rol, descripción y habilidades del agente.
class AgentDetailScreen extends StatelessWidget {
  const AgentDetailScreen({super.key, required this.agent});

  final Agent agent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final favorites = _maybeFavorites(context);
    final isFavorite = favorites?.isFavorite(agent.uuid) ?? false;
    final portraitUrl = _resolvePortraitUrl();
    final roleLabel = _resolveRoleLabel();
    final description = agent.description.trim().isNotEmpty
        ? agent.description.trim()
        : 'Sin descripción disponible.';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () => Navigator.of(context).maybePop(),
                    borderRadius: BorderRadius.circular(6),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            size: 16,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'VOLVER',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w600,
                              fontSize: 11,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (favorites != null)
                    IconButton(
                      onPressed: () => favorites.toggleFavorite(agent.uuid),
                      tooltip: isFavorite
                          ? 'Quitar de favoritos'
                          : 'Agregar a favoritos',
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: colors.primary,
                        size: 24,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 246,
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(10),
                ),
                clipBehavior: Clip.antiAlias,
                child: portraitUrl != null
                    ? Image.network(
                        portraitUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (_, _, _) =>
                            _buildPortraitFallback(colors),
                      )
                    : _buildPortraitFallback(colors),
              ),
              const SizedBox(height: 16),
              Text(
                agent.displayName.toUpperCase(),
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 34,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                roleLabel,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 10,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                description,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  height: 1.45,
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'HABILIDADES',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: colors.onSurface,
                ),
              ),
              const SizedBox(height: 10),
              if (agent.abilities.isEmpty)
                Text(
                  'Sin habilidades registradas.',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                )
              else
                for (var i = 0; i < agent.abilities.length; i++) ...[
                  if (i > 0) const SizedBox(height: 8),
                  AbilityTile(ability: agent.abilities[i]),
                ],
              if (favorites != null) ...[
                const SizedBox(height: 18),
                FavoriteToggleButton(
                  isFavorite: isFavorite,
                  onPressed: () => favorites.toggleFavorite(agent.uuid),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  FavoritesProvider? _maybeFavorites(BuildContext context) {
    try {
      return context.watch<FavoritesProvider>();
    } on ProviderNotFoundException {
      return null;
    }
  }

  String? _resolvePortraitUrl() {
    final portrait = agent.fullPortrait?.trim();
    if (portrait != null && portrait.isNotEmpty) {
      return portrait;
    }
    final icon = agent.displayIcon?.trim();
    if (icon != null && icon.isNotEmpty) {
      return icon;
    }
    return null;
  }

  String _resolveRoleLabel() {
    final roleName = agent.role?.displayName.trim();
    if (roleName != null && roleName.isNotEmpty) {
      return roleName.toUpperCase();
    }
    return 'SIN ROL';
  }

  Widget _buildPortraitFallback(ColorScheme colors) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'IMAGEN DEL AGENTE',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            agent.displayName.toUpperCase(),
            style: TextStyle(
              fontFamily: 'BarlowCondensed',
              fontWeight: FontWeight.w700,
              fontSize: 56,
              color: colors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
