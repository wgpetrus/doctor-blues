import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Topbar com botao de acao a esquerda e titulo centralizado.
class DbluesTopbar extends StatelessWidget {
  const DbluesTopbar({
    super.key,
    required this.title,
    required this.leftLabel,
    this.onLeftTap,
  });

  final String title;
  final String leftLabel;
  final VoidCallback? onLeftTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: onLeftTap,
            child: Text(
              leftLabel,
              style: Get.textTheme.titleMedium?.copyWith(
                color: AppColors.brand60,
              ),
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: Get.textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(),
          const SizedBox(width: AppSizes.headerHeight),
        ],
      ),
    );
  }
}
