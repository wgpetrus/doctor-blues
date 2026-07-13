import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';

/// AppBar da tela de resultados com resumo da busca (especialidade + localização).
class DbluesResultadosappbar extends StatelessWidget {
  const DbluesResultadosappbar({
    super.key,
    required this.especialidade,
    required this.localizacao,
    required this.on_voltar,
    required this.on_editar_busca,
  });

  final String especialidade;
  final String localizacao;
  final VoidCallback on_voltar;
  final VoidCallback on_editar_busca;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s04,
        vertical: AppSpacing.s05,
      ),
      color: AppColors.heroBg,
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: on_voltar,
                child: const Icon(
                  CarbonIcons.arrow_left,
                  size: 20,
                  color: AppColors.textOnColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s04),
          GestureDetector(
            onTap: on_editar_busca,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s05,
                vertical: AppSpacing.s04,
              ),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.textSecondary,
                    width: 2,
                  ),
                  left: BorderSide(
                    color: AppColors.textSecondary,
                    width: 2,
                  ),
                  right: BorderSide(
                    color: AppColors.textPrimary,
                    width: 2,
                  ),
                  bottom: BorderSide(
                    color: AppColors.textPrimary,
                    width: 2,
                  ),
                ),
                color: AppColors.layer01,
                boxShadow: AppShadows.dropdown,
              ),
              child: Row(
                children: [
                  const Icon(
                    CarbonIcons.search,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.s03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          especialidade,
                          style: Get.textTheme.titleLarge?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          localizacao,
                          style: Get.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
