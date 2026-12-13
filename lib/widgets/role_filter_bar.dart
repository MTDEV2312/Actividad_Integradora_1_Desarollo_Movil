import 'package:material_ui/material_ui.dart';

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
    final colors = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < roles.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            _buildChip(roles[i], colors),
          ],
        ],
      ),
    );
  }

  Widget _buildChip(String role, ColorScheme colors) {
    final isSelected = selectedRole == role;
    return Semantics(
      button: true,
      selected: isSelected,
      label: 'Filtrar por rol $role',
      child: Material(
        color: isSelected ? colors.primary : colors.surface,
        borderRadius: BorderRadius.circular(5),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => onSelected(role),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Text(
              role,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 11,
                color: isSelected ? colors.onPrimary : colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}