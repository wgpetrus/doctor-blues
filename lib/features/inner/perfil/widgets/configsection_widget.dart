import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app_theme.dart';

/// Secao de configuracoes com titulo e card de itens.
class DbluesConfigSection extends StatelessWidget {
  const DbluesConfigSection({
    super.key,
    this.title,
    required this.children,
  });

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.s06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.s06,
                0,
                AppSpacing.s06,
                AppSpacing.s03,
              ),
              child: Text(
                title!.toUpperCase(),
                style: Get.textTheme.labelSmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ],
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
            decoration: BoxDecoration(
              color: AppColors.layer01,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(children: children),
          ),
        ],
      ),
    );
  }
}
