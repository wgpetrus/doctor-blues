import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Botão de horário disponível para agendamento.
class DbluesMedicohorario extends StatelessWidget {
  const DbluesMedicohorario({
    super.key,
    required this.time,
    required this.onTap,
  });

  final String time;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s03,
          vertical: AppSpacing.s04,
        ),
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border.all(
            color: AppColors.brand40,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            time,
            style: Get.textTheme.labelLarge?.copyWith(
              color: AppColors.brand70,
            ),
          ),
        ),
      ),
    );
  }
}
