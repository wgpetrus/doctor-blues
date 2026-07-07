import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../../app_theme.dart';
import '../../../../../core/widgets/feedback/dblues_rating.dart';

/// Card de avaliação de paciente.
class DbluesMedicoavaliacao extends StatelessWidget {
  const DbluesMedicoavaliacao({
    super.key,
    required this.author,
    required this.date,
    required this.rating,
    required this.comment,
    required this.verified,
  });

  final String author;
  final String date;
  final double rating;
  final String comment;
  final bool verified;

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[parts.length - 1][0]}';
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border.all(
          color: AppColors.borderSubtle,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: AppColors.brand10,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    _getInitials(author),
                    style: Get.textTheme.labelMedium?.copyWith(
                      color: AppColors.brand70,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.s03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          author,
                          style: Get.textTheme.labelLarge?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (verified) ...[
                          const SizedBox(width: AppSpacing.s02),
                          Icon(
                            CarbonIcons.checkmark_filled,
                            size: 14,
                            color: AppColors.success,
                          ),
                        ],
                      ],
                    ),
                    Text(
                      date,
                      style: Get.textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              DbluesRating(value: rating),
            ],
          ),
          const SizedBox(height: AppSpacing.s04),
          Text(
            comment,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}
