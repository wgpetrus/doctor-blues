import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/widgets/feedback/dblues_rating.dart';

/// Tile de profissional recomendado exibido na Home.
class DbluesProfissionaldestaque extends StatelessWidget {
  const DbluesProfissionaldestaque({
    super.key,
    required this.name,
    required this.role,
    required this.rating,
    required this.reviews,
    required this.photo,
    this.telehealth = false,
    this.onTap,
  });

  final String name;
  final String role;
  final double rating;
  final int reviews;
  final String photo;
  final bool telehealth;
  final VoidCallback? onTap;

  static String formatName(String name) {
    final partes = name.trim().split(RegExp(r'\s+'));
    if (partes.length <= 2) return name;

    final primeira_linha = partes.take(2).join(' ');
    final restante = partes.sublist(2).join(' ');
    return '$primeira_linha\n$restante';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppSizes.proTileWidth,
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border.all(color: AppColors.borderSubtle),
        ),
        // CORREÇÃO: O espaçamento de cima e debaixo agora é idêntico ao das laterais
        padding: const EdgeInsets.all(AppSpacing.s04),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // O card agora calcula sua altura com base no conteúdo real
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: AppRadius.sm,
                      child: Image.network(photo, fit: BoxFit.cover),
                    ),
                  ),
                  if (telehealth)
                    Positioned(
                      right: AppSpacing.s02,
                      bottom: AppSpacing.s02,
                      child: Container(
                        width: AppSizes.badgeMin + AppSpacing.s03,
                        height: AppSizes.badgeMin + AppSpacing.s03,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.borderSubtle,
                            width: 2,
                          ),
                          color: AppColors.brand60,
                          borderRadius: AppRadius.xs,
                        ),
                        child: const Icon(
                          CarbonIcons.video_chat,
                          size: 14,
                          color: AppColors.textOnColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.s03),
            Text(
              formatName(name),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Get.textTheme.labelLarge,
            ),
            Text(
              role,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Get.textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.s02),
            Row(
              children: [
                DbluesRating(value: rating),
                const SizedBox(width: AppSpacing.s02),
                Flexible(
                  child: Text(
                    '($reviews)',
                    style: Get.textTheme.bodySmall,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
