import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';

/// Ação exibida no rodapé do modal de agendamento.
class AgendamentoModalAction {
  const AgendamentoModalAction({
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool primary;
}

/// Modal base do fluxo de agendamento.
class DbluesAgendamentosheet extends StatelessWidget {
  const DbluesAgendamentosheet({
    super.key,
    required this.label,
    required this.title,
    required this.child,
    required this.actions,
    required this.onClose,
  });

  final String label;
  final String title;
  final Widget child;
  final List<AgendamentoModalAction> actions;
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
                    letterSpacing: 0.48,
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
          for (var i = 0; i < actions.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: actions[i].onTap,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 64),
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.s05,
                    vertical: AppSpacing.s03,
                  ),
                  color: actions[i].primary
                      ? AppColors.brand60
                      : AppColors.textPrimary,
                  child: Text(
                    actions[i].label,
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
}
