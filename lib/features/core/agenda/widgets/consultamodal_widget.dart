import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../app_theme.dart';

/// Estilo de ação do modal de consultas.
enum ConsultaModalEstilo { secundario, primario, perigo }

/// Ação exibida no rodapé do modal de consultas.
class ConsultaModalAcao {
  const ConsultaModalAcao({
    required this.label,
    required this.onTap,
    this.estilo = ConsultaModalEstilo.secundario,
  });

  final String label;
  final VoidCallback onTap;
  final ConsultaModalEstilo estilo;
}

/// Modal de confirmação do fluxo de consultas.
class DbluesConsultamodal extends StatelessWidget {
  const DbluesConsultamodal({
    super.key,
    required this.label,
    required this.title,
    required this.child,
    required this.acoes,
    required this.onClose,
  });

  final String label;
  final String title;
  final Widget child;
  final List<ConsultaModalAcao> acoes;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: onClose,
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
            onTap: onClose,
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
                onTap: acao.onTap,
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

  Color _corAcao(ConsultaModalEstilo estilo) {
    switch (estilo) {
      case ConsultaModalEstilo.primario:
        return AppColors.brand60;
      case ConsultaModalEstilo.perigo:
        return AppColors.danger;
      case ConsultaModalEstilo.secundario:
        return AppColors.textPrimary;
    }
  }
}
