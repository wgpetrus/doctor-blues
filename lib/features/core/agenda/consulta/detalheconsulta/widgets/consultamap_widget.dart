import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/data/mocks/consultas_mock.dart';

/// Mapa placeholder e endereço do consultório.
class DbluesConsultamap extends StatelessWidget {
  const DbluesConsultamap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderSubtle),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.layer02,
                AppColors.layer01.withValues(alpha: 0.9),
              ],
            ),
          ),
          alignment: Alignment.center,
          child: const Icon(
            CarbonIcons.location_filled,
            size: 36,
            color: AppColors.brand70,
          ),
        ),
        const SizedBox(height: AppSpacing.s04),
        Text(
          consultaEnderecoMock.nome,
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.5,
          ),
        ),
        const SizedBox(height: AppSpacing.s01),
        Text(
          consultaEnderecoMock.endereco,
          style: Get.textTheme.bodyMedium?.copyWith(
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
