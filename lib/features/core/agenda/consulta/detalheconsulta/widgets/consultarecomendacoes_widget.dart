import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/data/mocks/consultas_mock.dart';
import '../detalheconsulta_controller.dart';

/// Orientações exibidas no detalhe da consulta.
class DbluesConsultarecomendacoes extends StatelessWidget {
  const DbluesConsultarecomendacoes({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetalheconsultaController>();

    return Obx(() {
      final itens = [
        ...consultaGuiaMock,
        if (controller.guia_expandida.value) ...consultaGuiaExtraMock,
      ];

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                CarbonIcons.idea,
                size: 20,
                color: AppColors.brand60,
              ),
              const SizedBox(width: AppSpacing.s03),
              Text(
                'Orientações para pacientes',
                style: Get.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s04),
          for (final item in itens) _buildGuideItem(item),
          if (!controller.guia_expandida.value)
            GestureDetector(
              onTap: controller.expandirGuia,
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.s04),
                child: Text(
                  'Ver mais',
                  style: Get.textTheme.labelLarge?.copyWith(
                    color: AppColors.brand60,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildGuideItem(String texto) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s03),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 4, right: 12),
            child: Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.brand40,
              ),
            ),
          ),
          Expanded(
            child: Text(
              texto,
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
