import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_theme.dart';

/// Item de opção do [DbluesModeswitch].
class DbluesModeswitchItem {
  const DbluesModeswitchItem({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

/// Alternador segmentado de dois modos (ex.: presencial/online).
class DbluesModeswitch extends StatelessWidget {
  const DbluesModeswitch({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<DbluesModeswitchItem> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(items.length, (index) {
        final item = items[index];
        final isActive = index == selectedIndex;
        return GestureDetector(
          onTap: () => onChanged(index),
          child: Container(
            height: 32,
            constraints: const BoxConstraints(minWidth: 100),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
            decoration: BoxDecoration(
              color: isActive ? AppColors.brand60 : AppColors.layer01,
              border: isActive
                  ? null
                  : const Border(
                      bottom: BorderSide(
                        color: AppColors.textPrimary,
                        width: 0.75,
                      ),
                    ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item.icon,
                  size: 16,
                  color: isActive
                      ? AppColors.textOnColor
                      : AppColors.textPrimary,
                ),
                const SizedBox(width: AppSpacing.s03),
                Text(
                  item.label,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: isActive
                        ? AppColors.textOnColor
                        : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
