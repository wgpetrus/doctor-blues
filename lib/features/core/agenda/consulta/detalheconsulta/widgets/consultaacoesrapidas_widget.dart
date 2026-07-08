import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';

/// Ação rápida circular do detalhe da consulta.
class DbluesConsultaacoesrapidas extends StatelessWidget {
  const DbluesConsultaacoesrapidas({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.layer01,
              border: Border.all(color: AppColors.borderStrong),
            ),
            child: Icon(icon, size: 20, color: AppColors.iconPrimary),
          ),
          const SizedBox(height: AppSpacing.s02),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Get.textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              height: 1.3,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
