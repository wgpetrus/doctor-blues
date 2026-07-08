import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Toggle switch "Sou paciente novo".
class DbluesMedicotoggle extends StatelessWidget {
  const DbluesMedicotoggle({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => onChanged(!value),
          child: Container(
            width: 40,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: AppRadius.full,
              color: value ? AppColors.brand60 : AppColors.borderStrong,
              border: Border.all(
                color: value ? AppColors.brand60 : AppColors.borderStrong,
                width: 0.5,
              ),
            ),
            child: AnimatedAlign(
              duration: AppMotion.fast,
              curve: AppMotion.easing,
              alignment: value
                  ? const Alignment(0.75, 0)
                  : const Alignment(-0.75, 0),
              child: Container(
                width: 16,
                height: 16,
                decoration: const BoxDecoration(
                  color: AppColors.layer01,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.s03),
        Text(
          'Sou paciente novo',
          style: Get.textTheme.bodyMedium?.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
