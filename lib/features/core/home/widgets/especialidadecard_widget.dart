import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';

/// Card de especialidade em destaque na Home, com imagem ilustrativa.
class DbluesEspecialidadecard extends StatelessWidget {
  const DbluesEspecialidadecard({
    super.key,
    required this.label,
    required this.asset,
    this.onTap,
  });

  final String label;
  final String asset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.layer01,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s04,
          horizontal: AppSpacing.s02,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'lib/assets/images/especialidades/$asset',
              width: AppSizes.specIcon,
              height: AppSizes.specIcon,
            ),
            const SizedBox(height: AppSpacing.s03),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Get.textTheme.labelSmall?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card "Ver todas" ao final da grade de especialidades.
class DbluesEspecialidadecardVertodas extends StatelessWidget {
  const DbluesEspecialidadecardVertodas({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: AppColors.layer02,
        padding: const EdgeInsets.symmetric(
          vertical: AppSpacing.s04,
          horizontal: AppSpacing.s02,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              CarbonIcons.grid,
              size: AppSizes.specIcon,
              color: AppColors.brand60,
            ),
            const SizedBox(height: AppSpacing.s03),
            Text(
              'Ver todas',
              textAlign: TextAlign.center,
              style: Get.textTheme.labelSmall?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
