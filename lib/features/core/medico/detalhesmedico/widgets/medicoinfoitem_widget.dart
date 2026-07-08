import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Item de info rápida (endereço, telehealth) com ícone circular.
class DbluesMedicoinfoitem extends StatelessWidget {
  const DbluesMedicoinfoitem({
    super.key,
    required this.icon,
    required this.label,
    this.subLabel,
    this.trailing,
    this.showTopBorder = true,
  });

  final IconData icon;
  final String label;
  final String? subLabel;
  final Widget? trailing;
  final bool showTopBorder;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s04,
      ),
      decoration: showTopBorder
          ? const BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.borderSubtle,
                  width: 1,
                ),
              ),
            )
          : null,
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.brand10,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppColors.brand60,
            ),
          ),
          const SizedBox(width: AppSpacing.s04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subLabel != null) ...[
                  const SizedBox(height: AppSpacing.s01),
                  Text(
                    subLabel!,
                    style: Get.textTheme.bodySmall?.copyWith(
                      color: AppColors.brand60,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: AppSpacing.s04),
            trailing!,
          ],
        ],
      ),
    );
  }
}
