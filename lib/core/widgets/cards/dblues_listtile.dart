import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';
import 'dblues_card.dart';

/// Item de lista com ícone, título, subtítulo e ação opcional.
class DbluesListTile extends StatelessWidget {
  const DbluesListTile({
    super.key,
    this.icone,
    this.leading,
    required this.titulo,
    this.subtitulo,
    this.trailing,
    this.on_tap,
    this.mostrar_sete = false,
    this.icone_destaque = true,
    this.icone_mudo = false,
  });

  final IconData? icone;
  final Widget? leading;
  final String titulo;
  final String? subtitulo;
  final Widget? trailing;
  final VoidCallback? on_tap;
  final bool mostrar_sete;
  final bool icone_destaque;
  final bool icone_mudo;

  Widget? _buildLeading() {
    if (leading != null) return leading;
    if (icone == null) return null;

    final icon_widget = Icon(
      icone,
      size: 16,
      color: icone_mudo ? AppColors.textSecondary : AppColors.brand60,
    );

    if (!icone_destaque || icone_mudo) {
      return SizedBox(
        width: 32,
        height: 32,
        child: Center(child: icon_widget),
      );
    }

    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: AppColors.brand10,
        shape: BoxShape.circle,
      ),
      child: icon_widget,
    );
  }

  @override
  Widget build(BuildContext context) {
    final leading_widget = _buildLeading();

    return DbluesCard(
      on_tap: on_tap,
      child: Row(
        children: [
          if (leading_widget != null) ...[
            leading_widget,
            const SizedBox(width: AppSpacing.s04),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  titulo,
                  style: Get.textTheme.bodyLarge?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                if (subtitulo != null) ...[
                  const SizedBox(height: AppSpacing.s01),
                  Text(
                    subtitulo!,
                    style: Get.textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: AppSpacing.s03),
            trailing!,
          ] else if (mostrar_sete)
            const Icon(
              CarbonIcons.chevron_right,
              size: 16,
              color: AppColors.iconSecondary,
            ),
        ],
      ),
    );
  }
}
