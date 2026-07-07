import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app_theme.dart';
import '../../../../data/models/busca_model.dart';

/// Chip de disponibilidade (dia com horarios).
class DbluesDisponibilidadechip extends StatelessWidget {
  const DbluesDisponibilidadechip({super.key, required this.day, this.onTap});

  final DisponibilidadeDiaModel day;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final has_slots = day.count > 0;

    return GestureDetector(
      onTap: has_slots ? onTap : null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s02,
          vertical: AppSpacing.s03,
        ),
        decoration: BoxDecoration(
          color: has_slots ? AppColors.brand60 : AppColors.layer02,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              day.label,
              style: Get.textTheme.labelLarge?.copyWith(
                color: has_slots
                    ? AppColors.textOnColor
                    : AppColors.textPlaceholder,
              ),
            ),
            const SizedBox(height: AppSpacing.s01),
            Text(
              has_slots
                  ? '${day.count} horário${day.count > 1 ? 's' : ''}'
                  : 'Sem horários',
              style: Get.textTheme.labelSmall?.copyWith(
                color: has_slots
                    ? AppColors.textOnColor
                    : AppColors.textPlaceholder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
