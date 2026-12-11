import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/utils/valorant_rich_text.dart';

/// Tarjeta reutilizable que muestra la tecla, ícono, nombre y descripción de una habilidad.
class AbilityTile extends StatelessWidget {
  const AbilityTile({super.key, required this.ability});

  final AgentAbility ability;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final slotKey = _resolveSlotKey();
    final iconUrl = ability.displayIcon?.trim();
    final hasIcon = iconUrl != null && iconUrl.isNotEmpty;
    final description = ability.description.trim();
    final descriptionStyle = TextStyle(
      fontFamily: 'Inter',
      fontWeight: FontWeight.w400,
      fontSize: 11,
      height: 1.4,
      color: colors.onSurfaceVariant,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(6),
            ),
            clipBehavior: Clip.antiAlias,
            child: hasIcon
                ? Image.network(
                    iconUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => _buildSlotBadge(slotKey, colors),
                  )
                : _buildSlotBadge(slotKey, colors),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      slotKey,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        ability.displayName.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
                if (description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      style: descriptionStyle,
                      children: parseValorantRichText(
                        description,
                        baseStyle: descriptionStyle,
                        whiteBoldColor: colors.onSurface,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _resolveSlotKey() {
    switch (ability.slot) {
      case 'Ability1':
        return 'Q';
      case 'Ability2':
        return 'E';
      case 'Grenade':
        return 'C';
      case 'Ultimate':
        return 'X';
      case 'Passive':
        return 'P';
      default:
        final trimmed = ability.slot.trim();
        return trimmed.isNotEmpty ? trimmed.toUpperCase() : '•';
    }
  }

  Widget _buildSlotBadge(String slotKey, ColorScheme colors) {
    return Center(
      child: Text(
        slotKey,
        style: TextStyle(
          fontFamily: 'BarlowCondensed',
          fontWeight: FontWeight.w700,
          fontSize: 16,
          color: colors.primary,
        ),
      ),
    );
  }
}
