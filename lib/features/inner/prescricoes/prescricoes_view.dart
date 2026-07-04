import 'package:flutter/material.dart';

import '../../../app_theme.dart';

/// Tela Prescricoes — placeholder ate a feature ser implementada.
class PrescricoesView extends StatelessWidget {
  const PrescricoesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Center(
          child: Text(
            'Prescricoes',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
      ),
    );
  }
}
