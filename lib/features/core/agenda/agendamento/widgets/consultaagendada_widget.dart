import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';
import '../agendamento_controller.dart';
import 'agendamentosheet_widget.dart';

/// Dialog de sucesso exibido após confirmar o agendamento.
class DbluesConsultaagendada extends StatelessWidget {
  const DbluesConsultaagendada({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AgendamentoController>();

    return Obx(
      () => DbluesAgendamentosheet(
        label: 'Agendamento',
        title: 'Consulta agendada',
        onClose: controller.fecharAgendado,
        actions: [
          AgendamentoModalAction(
            label: 'Ver agenda',
            primary: true,
            onTap: controller.verAgenda,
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
                text: controller.medico_nome,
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
