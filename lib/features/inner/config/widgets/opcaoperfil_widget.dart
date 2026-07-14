import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';

/// Item de configuracao com icone, label e acao.
class DbluesOpcaoperfil extends StatelessWidget {
  const DbluesOpcaoperfil({
    super.key,
    required this.icon,
    required this.label,
    this.sub,
    this.value,
    this.isDanger = false,
    this.isToggle = false,
    this.isLast = false,
    this.toggleValue = false,
    this.onTap,
    this.onToggle,
  });

  final IconData icon;
  final String label;
  final String? sub;
  final String? value;
  final bool isDanger;
  final bool isToggle;
  final bool isLast;
  final bool toggleValue;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onToggle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isToggle ? () => onToggle?.call(!toggleValue) : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
          vertical: AppSpacing.s04,
        ),
        decoration: BoxDecoration(
          border: isLast
              ? null
              : const Border(bottom: BorderSide(color: AppColors.borderSubtle)),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: isDanger ? AppColors.dangerBg : AppColors.brand10,
                borderRadius: AppRadius.sm,
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: 18,
                color: isDanger ? AppColors.danger : AppColors.brand60,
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
                      fontWeight: FontWeight.w600,
                      color: isDanger
                          ? AppColors.danger
                          : AppColors.textPrimary,
                    ),
                  ),
                  if (sub != null) ...[
                    const SizedBox(height: AppSpacing.s01),
                    Text(
                      sub!,
                      style: Get.textTheme.labelSmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.s03),
            if (isToggle)
              _buildToggle()
            else if (value != null)
              Text(
                value!,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              )
            else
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

  Widget _buildToggle() {
    return Container(
      width: 40,
      height: 20,
      decoration: BoxDecoration(
        borderRadius: AppRadius.full,
        color: toggleValue ? AppColors.brand60 : AppColors.borderStrong,
      ),
      padding: const EdgeInsets.all(AppSpacing.s01),
      child: Align(
        alignment: toggleValue ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 16,
          height: 16,
          decoration: const BoxDecoration(
            color: AppColors.textOnColor,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
