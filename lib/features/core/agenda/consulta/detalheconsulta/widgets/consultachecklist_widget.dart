import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/helpers/snackbar_service.dart';

/// Checklist de preparo da consulta futura.
class DbluesConsultachecklist extends StatelessWidget {
  const DbluesConsultachecklist({
    super.key,
    required this.itens,
  });

  final List<(String label, String sub)> itens;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          for (var i = 0; i < itens.length; i++)
            _buildItem(itens[i].$1, itens[i].$2, isLast: i == itens.length - 1),
        ],
      ),
    );
  }

  Widget _buildItem(String label, String sub, {required bool isLast}) {
    return GestureDetector(
      onTap: SnackbarService.emDesenvolvimento,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
          vertical: AppSpacing.s04,
        ),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : const Border(
                  bottom: BorderSide(color: AppColors.borderSubtle),
                ),
        ),
        child: Row(
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.borderStrong,
                  width: 1.5,
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s04),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: Get.textTheme.bodyMedium),
                  const SizedBox(height: AppSpacing.s01),
                  Text(
                    sub,
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              CarbonIcons.chevron_right,
              size: 16,
              color: AppColors.iconSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
