import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../../app_theme.dart';

/// Campo de busca grande com icone e botao limpar.
class DbluesSearchfield extends StatelessWidget {
  const DbluesSearchfield({
    super.key,
    required this.query,
    required this.placeholder,
    required this.onChanged,
    required this.onClear,
    this.icon = const Icon(CarbonIcons.search),
  });

  final String query;
  final String placeholder;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderStrong)),
      ),
      child: Row(
        children: [
          IconTheme(
            data: const IconThemeData(color: AppColors.textSecondary, size: 20),
            child: icon,
          ),
          const SizedBox(width: AppSpacing.s03),
          Expanded(
            child: Text(
              query.isEmpty ? placeholder : query,
              style: Get.textTheme.bodyLarge?.copyWith(
                color: query.isEmpty
                    ? AppColors.textPlaceholder
                    : AppColors.textPrimary,
              ),
            ),
          ),
          if (query.isNotEmpty)
            GestureDetector(
              onTap: onClear,
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: AppColors.borderSubtle,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CarbonIcons.close,
                  size: 14,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
