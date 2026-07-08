import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';

/// Card de identidade do usuario na tela de configuracoes.
class DbluesCartoidentificacao extends StatelessWidget {
  const DbluesCartoidentificacao({
    super.key,
    required this.nome,
    required this.email,
    this.onEdit,
  });

  final String nome;
  final String email;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s05,
        0,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s06,
      ),
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildAvatar(),
              const SizedBox(width: AppSpacing.s05),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s01),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s05),
          GestureDetector(
            onTap: onEdit,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(minHeight: 42),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.brand60),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    CarbonIcons.edit,
                    size: 15,
                    color: AppColors.brand60,
                  ),
                  const SizedBox(width: AppSpacing.s02),
                  Text(
                    'Editar perfil',
                    style: Get.textTheme.labelLarge?.copyWith(
                      color: AppColors.brand60,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.heroBg, AppColors.brand60],
        ),
        borderRadius: AppRadius.full,
      ),
      alignment: Alignment.center,
      child: Text(
        _iniciais(),
        style: Get.textTheme.displaySmall?.copyWith(
          color: AppColors.textOnColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  String _iniciais() {
    final partes = nome.trim().split(RegExp(r'\s+'));
    if (partes.length >= 2) {
      return '${partes.first[0]}${partes.last[0]}'.toUpperCase();
    }
    return partes.first.substring(0, 1).toUpperCase();
  }
}
