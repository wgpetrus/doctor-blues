import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../medicos/detalhesmedico/detalhesmedico_controller.dart';
import 'agendamentomodal_widget.dart';

/// Dialog de sucesso exibido após confirmar o agendamento.
class DbluesConsultaagendada extends StatelessWidget {
  const DbluesConsultaagendada({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetalhesmedicoController>();

    return Obx(
      () => DbluesAgendamentomodal(
        label: 'Agendamento',
        title: 'Consulta agendada',
        onClose: controller.fecharAgendado,
        actions: [
          AgendamentoModalAction(
            label: 'Ver agenda',
            primary: true,
            onTap: () {
              controller.verAgenda();
              SnackbarService.emDesenvolvimento();
            },
          ),
        ],
        child: Text.rich(
          TextSpan(
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            children: [
              const TextSpan(text: 'Sua consulta com '),
              TextSpan(
                text: controller.nome.value,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const TextSpan(text: ' foi agendada com sucesso.'),
            ],
          ),
        ),
      ),
    );
  }
}
