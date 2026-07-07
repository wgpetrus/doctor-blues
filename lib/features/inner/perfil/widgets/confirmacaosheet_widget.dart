import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';

/// Bottom sheet de acao destrutiva.
class DbluesConfirmacaosheet extends StatelessWidget {
  const DbluesConfirmacaosheet({
    super.key,
    required this.isOpen,
    required this.onClose,
    required this.onConfirm,
    required this.title,
    required this.description,
    required this.confirmLabel,
    this.cancelLabel = 'Cancelar',
  });

  final bool isOpen;
  final VoidCallback onClose;
  final VoidCallback onConfirm;
  final String title;
  final String description;
  final String confirmLabel;
  final String cancelLabel;

  @override
  Widget build(BuildContext context) {
    if (!isOpen) {
      return const SizedBox.shrink();
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            child: const ColoredBox(color: AppColors.scrim),
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: AppColors.layer01,
            elevation: 16,
            shadowColor: AppColors.shadowDark,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s05,
                  AppSpacing.s05,
                  AppSpacing.s05,
                  AppSpacing.s06,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: onClose,
                        child: const Icon(
                          CarbonIcons.close,
                          size: 24,
                          color: AppColors.iconSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s04),
                    Text(
                      title,
                      style: Get.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s03),
                    Text(
                      description,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.55,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s06),
                    _buildDangerButton(confirmLabel, onConfirm),
                    const SizedBox(height: AppSpacing.s03),
                    _buildGhostButton(cancelLabel, onClose),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDangerButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        color: AppColors.danger,
        child: Text(
          label,
          style: Get.textTheme.titleMedium?.copyWith(
            color: AppColors.textOnColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildGhostButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border.all(color: AppColors.borderStrong),
        ),
        child: Text(
          label,
          style: Get.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
