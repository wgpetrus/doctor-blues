import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Avatar grande do médico na seção hero (96x96).
class DbluesMedicoavatar extends StatelessWidget {
  const DbluesMedicoavatar({
    super.key,
    required this.photo,
    required this.name,
  });

  final String photo;
  final String name;

  String _getInitials(String name) {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[parts.length - 1][0]}';
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = photo.isNotEmpty;

    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: AppColors.brand40,
        borderRadius: AppRadius.sm,
        border: Border.all(
          color: AppColors.borderSubtle,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: hasPhoto
          ? ClipRRect(
              borderRadius: AppRadius.sm,
              child: Image.network(
                photo,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _buildInitials(),
              ),
            )
          : _buildInitials(),
    );
  }

  Widget _buildInitials() {
    return Center(
      child: Text(
        _getInitials(name),
        style: Get.textTheme.titleLarge?.copyWith(
          color: AppColors.textOnColor,
          fontSize: 28,
        ),
      ),
    );
  }
}
