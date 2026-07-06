import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';
import 'prescricoes_controller.dart';
import 'widgets/prescricaocard_widget.dart';

/// Tela de prescricoes do paciente.
class PrescricoesView extends StatelessWidget {
  const PrescricoesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PrescricoesController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Obx(() {
                if (controller.is_loading.value) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final lista = controller.lista;
                if (lista.isEmpty) {
                  return _buildEmpty();
                }

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: lista.length,
                  itemBuilder: (_, index) {
                    return DbluesPrescricaocard(prescricao: lista[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(
        top: AppSpacing.s05,
        left: AppSpacing.s05,
        right: AppSpacing.s05,
        bottom: AppSpacing.s04,
      ),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Prescrições',
            style: Get.textTheme.displaySmall?.copyWith(
              fontSize: 22,
              letterSpacing: -0.1,
            ),
          ),
          const SizedBox(height: AppSpacing.s01),
          Text(
            'Medicamentos prescritos pelos seus médicos',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.s05,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Nenhuma prescrição encontrada',
              style: Get.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.s03),
            Text(
              'As prescrições emitidas pelos seus médicos aparecerão aqui.',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
