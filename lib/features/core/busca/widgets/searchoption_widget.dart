import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../../app_theme.dart';

/// Item de especialidade na lista de busca.
class DbluesSearchoption extends StatelessWidget {
  const DbluesSearchoption({
    super.key,
    required this.label,
    this.icon = const Icon(CarbonIcons.stethoscope),
    this.onTap,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
          vertical: AppSpacing.s05,
        ),
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.brand10,
                shape: BoxShape.circle,
              ),
              child: IconTheme(
                data: const IconThemeData(color: AppColors.brand60, size: 16),
                child: icon,
              ),
            ),
            const SizedBox(width: AppSpacing.s04),
            Expanded(
              child: Text(
                label,
                style: Get.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
