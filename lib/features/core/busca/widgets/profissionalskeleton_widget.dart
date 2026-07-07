import 'package:flutter/material.dart';
import '../../../../app_theme.dart';

/// Skeleton de card de profissional (loading).
class DbluesProfissionalskeleton extends StatelessWidget {
  const DbluesProfissionalskeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColors.layer01,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s04,
            vertical: AppSpacing.s05,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: AppSizes.avatarMd,
                    height: AppSizes.avatarMd,
                    decoration: const BoxDecoration(
                      color: AppColors.layerHover,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s04),
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          height: AppSpacing.s04,
                          color: AppColors.layerHover,
                        ),
                        const SizedBox(height: AppSpacing.s03),
                        Container(
                          width: double.infinity,
                          height: AppSpacing.s04,
                          color: AppColors.layerHover,
                        ),
                        const SizedBox(height: AppSpacing.s03),
                        Container(
                          width: 60,
                          height: AppSpacing.s04,
                          color: AppColors.layerHover,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.s05),
              Wrap(
                spacing: AppSpacing.s03,
                runSpacing: AppSpacing.s03,
                children: List.generate(
                  4,
                  (_) => SizedBox(
                    width:
                        (MediaQuery.of(context).size.width -
                            AppSpacing.s04 * 2 -
                            AppSpacing.s03 * 3) /
                        4,
                    height: 48,
                    child: Container(color: AppColors.layerHover),
                  ),
                ),
              ),
            ],
          ),
        ),
        const ColoredBox(
          color: AppColors.bg,
          child: SizedBox(height: AppSpacing.s03, width: double.infinity),
        ),
      ],
    );
  }
}
