import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';

/// Posição do ícone opcional no [DbluesButton].
enum DbluesIconPosition { start, end }

/// Botão de ação primária do app, ocupando a largura disponível.
class DbluesButton extends StatelessWidget {
  const DbluesButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.iconPosition = DbluesIconPosition.end,
    this.height = 48,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final DbluesIconPosition iconPosition;
  final double height;

  @override
  Widget build(BuildContext context) {
    final labelWidget = Text(
      label,
      style: Get.textTheme.titleMedium?.copyWith(color: AppColors.textOnColor),
    );

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brand60,
          foregroundColor: AppColors.textOnColor,
          elevation: 0,
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.none),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
        ),
        child: icon == null ? labelWidget : _buildWithIcon(labelWidget),
      ),
    );
  }

  Widget _buildWithIcon(Widget labelWidget) {
    final iconWidget = Icon(icon, size: 20, color: AppColors.textOnColor);

    if (iconPosition == DbluesIconPosition.start) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          iconWidget,
          const SizedBox(width: AppSpacing.s03),
          labelWidget,
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [labelWidget, iconWidget],
    );
  }
}
