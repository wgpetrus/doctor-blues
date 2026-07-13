import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app_theme.dart';
import '../../../core/widgets/navigation/dblues_appbar.dart';
import 'prescricao_controller.dart';
import 'widgets/prescricaocard_widget.dart';

/// Tela de prescricoes do paciente.
class PrescricaoView extends StatelessWidget {
  const PrescricaoView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PrescricaoController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            DbluesAppBar.minimo(
              titulo: 'Prescrições',
              subtitulo: 'Medicamentos prescritos pelos seus médicos',
            ),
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
