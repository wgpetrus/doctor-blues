import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app_theme.dart';

/// Divisor horizontal com rótulo central (fluxo de autenticação).
class DbluesAuthDivider extends StatelessWidget {
  const DbluesAuthDivider({super.key, this.label = 'Opções alternativas'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: AppColors.borderSubtle, height: 1),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
          child: Text(
            label,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        const Expanded(
          child: Divider(color: AppColors.borderSubtle, height: 1),
        ),
      ],
    );
  }
}
