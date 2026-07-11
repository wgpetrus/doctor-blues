import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';

/// Estilo visual da ação no rodapé do modal.
enum DbluesModalActionStyle { secundario, primario, perigo }

/// Ação exibida no rodapé do modal.
class DbluesModalAction {
  const DbluesModalAction({
    required this.label,
    required this.on_tap,
    this.estilo = DbluesModalActionStyle.secundario,
  });

  final String label;
  final VoidCallback on_tap;
  final DbluesModalActionStyle estilo;
}

/// Modal centralizado com header, conteúdo e ações no rodapé.
class DbluesModal extends StatelessWidget {
  const DbluesModal({
    super.key,
    required this.label,
    required this.title,
    required this.child,
    required this.acoes,
    required this.on_close,
  });

  final String label;
  final String title;
  final Widget child;
  final List<DbluesModalAction> acoes;
  final VoidCallback on_close;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: on_close,
          child: const ColoredBox(
            color: AppColors.scrim,
            child: SizedBox.expand(),
          ),
        ),
        Center(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
            constraints: const BoxConstraints(maxWidth: 480),
            decoration: const BoxDecoration(
              color: AppColors.layer01,
              boxShadow: AppShadows.modal,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHead(),
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.s05),
                  child: child,
                ),
                _buildActions(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHead() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: Get.textTheme.labelMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s02),
                Text(title, style: Get.textTheme.displayMedium),
              ],
            ),
          ),
          GestureDetector(
            onTap: on_close,
            child: const SizedBox(
              width: 32,
              height: 32,
              child: Icon(
                CarbonIcons.close,
                size: 20,
                color: AppColors.iconPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        children: [
          for (final acao in acoes)
            Expanded(
              child: GestureDetector(
                onTap: acao.on_tap,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 64),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s05,
                    vertical: AppSpacing.s03,
                  ),
                  color: _corAcao(acao.estilo),
                  child: Text(
                    acao.label,
                    style: Get.textTheme.labelLarge?.copyWith(
                      color: AppColors.textOnColor,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Color _corAcao(DbluesModalActionStyle estilo) {
    switch (estilo) {
      case DbluesModalActionStyle.primario:
        return AppColors.brand60;
      case DbluesModalActionStyle.perigo:
        return AppColors.danger;
      case DbluesModalActionStyle.secundario:
        return AppColors.textPrimary;
    }
  }
}
