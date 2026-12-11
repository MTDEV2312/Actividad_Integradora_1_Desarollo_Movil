import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Tarjeta principal de Inicio que destaca un agente con acceso directo a su detalle.
class FeaturedAgentCard extends StatelessWidget {
  const FeaturedAgentCard({
    super.key,
    required this.agent,
    required this.onTap,
  });

  final Agent agent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final portraitUrl = _resolvePortraitUrl();
    final roleName = agent.role?.displayName.trim();
    final roleLabel = (roleName != null && roleName.isNotEmpty)
        ? roleName.toUpperCase()
        : 'SIN ROL';
    final description = agent.description.trim().isNotEmpty
        ? agent.description.trim()
        : 'Sin descripción disponible.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'AGENTE DESTACADO',
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 112,
                height: 142,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                clipBehavior: Clip.antiAlias,
                child: portraitUrl != null
                    ? Image.network(
                        portraitUrl,
                        fit: BoxFit.cover,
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
                      style: TextStyle(
                        fontFamily: 'BarlowCondensed',
                        fontWeight: FontWeight.w700,
                        fontSize: 28,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      roleLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 11,
                        height: 1.35,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              textStyle: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 11,
              ),
            ),
            child: const Text('VER AGENTE  →'),
          ),
        ],
      ),
    );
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
          fontSize: 68,
          color: AppColors.darkNavy,
        ),
      ),
    );
  }
}
