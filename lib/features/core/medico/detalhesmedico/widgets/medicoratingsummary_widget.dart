import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/widgets/feedback/dblues_rating.dart';
import '../detalhesmedico_controller.dart';
import '../../medico_model.dart';

/// Resumo de avaliações com nota geral e breakdown.
class DbluesMedicoratingsummary extends StatelessWidget {
  const DbluesMedicoratingsummary({
    super.key,
    required this.controller,
    required this.perfil,
  });

  final DetalhesmedicoController controller;
  final MedicoModel perfil;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      color: AppColors.layer02,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(
            () => Column(
              children: [
                Text(
                  controller.nota.value.toStringAsFixed(1),
                  style: Get.textTheme.displayLarge?.copyWith(
                    fontSize: 40,
                    fontWeight: FontWeight.w300,
                    height: 1,
                  ),
                ),
                DbluesRating(value: controller.nota.value, size: 16),
                Text(
                  '${controller.total_avaliacoes.value} avaliações',
                  style: Get.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s06),
          Expanded(
            child: Column(
              children: [
                _buildBreakdownRow(
                  'Tempo de espera',
                  perfil.nota_espera,
                ),
                const SizedBox(height: AppSpacing.s04),
                _buildBreakdownRow(
                  'Atendimento',
                  perfil.nota_atendimento,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(label, style: Get.textTheme.bodySmall),
        ),
        Row(
          children: [
            Text(
              value.toStringAsFixed(1),
              style: Get.textTheme.labelMedium,
            ),
            const SizedBox(width: AppSpacing.s02),
            DbluesRating(value: value),
          ],
        ),
      ],
    );
  }
}
