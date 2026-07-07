import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/widgets/feedback/dblues_rating.dart';

/// Card de profissional nos resultados da busca.
class DbluesProfissionalcard extends StatelessWidget {
  const DbluesProfissionalcard({
    super.key,
    required this.name,
    required this.role,
    required this.rating,
    required this.reviews,
    required this.photo,
    required this.address,
    required this.distanceKm,
    required this.highlights,
    this.telehealth = false,
    this.onTap,
  });

  final String name;
  final String role;
  final double rating;
  final int reviews;
  final String photo;
  final String address;
  final double distanceKm;
  final List<String> highlights;
  final bool telehealth;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.full,
                child: Image.network(
                  photo,
                  width: AppSizes.avatarMd,
                  height: AppSizes.avatarMd,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: AppSpacing.s04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: Get.textTheme.titleLarge?.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: AppSpacing.s01),
                          child: Text(
                            role,
                            style: Get.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s02),
                        if (telehealth)
                          Padding(
                            padding: const EdgeInsets.only(top: AppSpacing.s01),
                            child: Icon(
                              CarbonIcons.video_chat,
                              size: 14,
                              color: AppColors.brand60,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s02),
                    Row(
                      children: [
                        DbluesRating(value: rating),
                        const SizedBox(width: AppSpacing.s02),
                        Text(
                          rating.toStringAsFixed(1),
                          style: Get.textTheme.labelLarge?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.s02),
                        Text('($reviews)', style: Get.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s04),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '$address ',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                TextSpan(
                  text: '· $distanceKm km',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPlaceholder,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
