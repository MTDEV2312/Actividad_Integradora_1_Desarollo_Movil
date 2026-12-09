import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Barra horizontal desplazable con los filtros por rol táctico.
class RoleFilterBar extends StatelessWidget {
  const RoleFilterBar({
    super.key,
    required this.selectedRole,
    required this.onSelected,
  });

  static const String allRoles = 'TODOS';

  static const List<String> roles = [
    allRoles,
    'DUELISTA',
    'INICIADOR',
    'CONTROLADOR',
    'CENTINELA',
  ];

  final String selectedRole;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < roles.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            _buildChip(roles[i]),
          ],
        ],
      ),
    );
  }

  Widget _buildChip(String role) {
    final isSelected = selectedRole == role;
    return Material(
      color: isSelected ? AppColors.valorantRed : AppColors.surface,
      borderRadius: BorderRadius.circular(5),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => onSelected(role),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Text(
            role,
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
              fontSize: 10,
              color: isSelected ? Colors.white : AppColors.mutedText,
            ),
          ),
        ),
      ),
    );
  }
}
