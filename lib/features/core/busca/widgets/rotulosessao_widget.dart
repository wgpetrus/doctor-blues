import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Label de secao (ex: "ESPECIALIDADES POPULARES").
class DbluesRotulosessao extends StatelessWidget {
  const DbluesRotulosessao({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s04,
      ),
      color: AppColors.layer02,
      child: Text(
        label,
        style: Get.textTheme.labelMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
    );
  }
}
