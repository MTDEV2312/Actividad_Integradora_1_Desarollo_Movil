import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Tarjeta reutilizable que muestra el retrato, nombre y rol de un agente.
class AgentCard extends StatelessWidget {
  const AgentCard({super.key, required this.agent, this.onTap});

  final Agent agent;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final imageUrl = _resolveImageUrl();
    final roleLabel = _resolveRoleLabel();

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(9),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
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
          ),
          const SizedBox(height: 6),
          Text(
            agent.displayName.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'BarlowCondensed',
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.lightText,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            roleLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              color: AppColors.valorantRed,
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

  String _resolveRoleLabel() {
    final roleName = agent.role?.displayName.trim();
    if (roleName != null && roleName.isNotEmpty) {
      return roleName.toUpperCase();
    }
    return 'SIN ROL';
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
          fontSize: 52,
          color: AppColors.valorantRed,
        ),
      ),
    );
  }
}
