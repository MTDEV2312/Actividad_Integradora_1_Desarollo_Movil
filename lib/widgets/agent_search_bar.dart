import 'package:material_ui/material_ui.dart';
import 'package:valorant_dex/utils/app_theme.dart';

/// Barra de búsqueda con validación para filtrar agentes por nombre.
class AgentSearchBar extends StatelessWidget {
  const AgentSearchBar({
    super.key,
    required this.formKey,
    required this.controller,
    required this.hasActiveFilter,
    required this.onSubmit,
    required this.onClear,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool hasActiveFilter;
  final VoidCallback onSubmit;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final baseBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: BorderSide.none,
    );

    return Form(
      key: formKey,
      child: TextFormField(
        controller: controller,
        textInputAction: TextInputAction.search,
        onFieldSubmitted: (_) => onSubmit(),
        style: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          fontSize: 12,
          color: AppColors.lightText,
        ),
        validator: (value) {
          final trimmed = value?.trim() ?? '';
          if (trimmed.isEmpty) {
            return 'Ingresa un nombre para buscar.';
          }
          if (trimmed.length < 2) {
            return 'Ingresa al menos 2 caracteres.';
          }
          return null;
        },
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.surface,
          hintText: 'Buscar agente...',
          hintStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.mutedText,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 18,
            color: AppColors.mutedText,
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (context, value, _) {
              final showClear = value.text.isNotEmpty || hasActiveFilter;
              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showClear)
                    IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      color: AppColors.mutedText,
                      tooltip: 'Limpiar búsqueda',
                      onPressed: onClear,
                    ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward, size: 18),
                    color: AppColors.valorantRed,
                    tooltip: 'Buscar',
                    onPressed: onSubmit,
                  ),
                ],
              );
            },
          ),
          errorStyle: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w400,
            fontSize: 10,
            color: AppColors.valorantRed,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          border: baseBorder,
          enabledBorder: baseBorder,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: AppColors.raisedSurface),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: AppColors.valorantRed),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: AppColors.valorantRed),
          ),
        ),
      ),
    );
  }
}
