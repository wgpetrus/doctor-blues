import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../app_theme.dart';

/// Alternador segmentado presencial/vídeo da tela de detalhes do médico.
class DbluesMedicotipoatendimento extends StatelessWidget {
  const DbluesMedicotipoatendimento({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
    required this.presencialIcon,
    required this.videoIcon,
    this.videoEnabled = true,
  });

  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final IconData presencialIcon;
  final IconData videoIcon;
  final bool videoEnabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s02),
      color: AppColors.layer02,
      child: Row(
        children: [
          Expanded(
            child: _buildOption(
              index: 0,
              label: 'Presencial',
              icon: presencialIcon,
              enabled: true,
            ),
          ),
          Expanded(
            child: _buildOption(
              index: 1,
              label: 'Vídeo',
              icon: videoIcon,
              enabled: videoEnabled,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOption({
    required int index,
    required String label,
    required IconData icon,
    required bool enabled,
  }) {
    final isActive = selectedIndex == index;

    return GestureDetector(
      onTap: enabled ? () => onChanged(index) : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: Container(
          constraints: const BoxConstraints(minHeight: 40),
          padding: const EdgeInsets.all(AppSpacing.s03),
          decoration: BoxDecoration(
            color: isActive ? AppColors.layer01 : null,
            boxShadow: isActive ? AppShadows.dropdown : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: isActive ? AppColors.brand60 : AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.s02),
              Text(
                label,
                style: Get.textTheme.labelLarge?.copyWith(
                  color: isActive ? AppColors.brand60 : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
