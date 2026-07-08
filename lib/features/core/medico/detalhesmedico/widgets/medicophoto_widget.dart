import 'package:flutter/material.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../../app_theme.dart';

/// Tile de foto do consultório (placeholder).
class DbluesMedicophoto extends StatelessWidget {
  const DbluesMedicophoto({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.layer02,
          border: Border.all(
            color: AppColors.borderSubtle,
            width: 1,
          ),
        ),
        child: const Center(
          child: Icon(
            CarbonIcons.image,
            size: 24,
            color: AppColors.iconSecondary,
          ),
        ),
      ),
    );
  }
}
