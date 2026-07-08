import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';

/// Segmented control de abas da lista de consultas.
class DbluesConsultaabas extends StatelessWidget {
  const DbluesConsultaabas({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final int selected;
  final ValueChanged<int> onChanged;

  static const _labels = ['Futuras', 'Completas', 'Canceladas'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s04,
      ),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Container(
        color: AppColors.layer02,
        padding: const EdgeInsets.all(AppSpacing.s02),
        child: Row(
          children: List.generate(_labels.length, (index) {
            final isActive = index == selected;
            return Expanded(
              child: GestureDetector(
                onTap: () => onChanged(index),
                child: AnimatedContainer(
                  duration: AppMotion.fast,
                  curve: AppMotion.easing,
                  constraints: const BoxConstraints(minHeight: 36),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.layer01 : AppColors.transparent,
                    boxShadow: isActive
                        ? const [
                            BoxShadow(
                              color: AppColors.shadowMedium,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    _labels[index],
                    style: Get.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: isActive
                          ? AppColors.brand60
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
