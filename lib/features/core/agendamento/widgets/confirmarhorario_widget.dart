import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../medicos/detalhesmedico/detalhesmedico_controller.dart';
import 'agendamentodetail_widget.dart';
import 'agendamentosheet_widget.dart';

/// Dialog de confirmação de horário exibido ao selecionar um slot.
class DbluesConfirmarhorario extends StatelessWidget {
  const DbluesConfirmarhorario({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetalhesmedicoController>();

    return Obx(() {
      final local = controller.local_atual;

      return DbluesAgendamentosheet(
        label: 'Agendamento',
        title: 'Confirmar horário',
        onClose: controller.cancelarHorario,
        actions: [
          AgendamentoModalAction(
            label: 'Cancelar',
            onTap: controller.cancelarHorario,
          ),
          AgendamentoModalAction(
            label: 'Confirmar',
            primary: true,
            onTap: controller.confirmarHorario,
          ),
        ],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DbluesAgendamentodetail(
              label: 'Médico',
              value: controller.nome.value,
            ),
            DbluesAgendamentodetail(
              label: 'Tipo',
              value: controller.presencial ? 'Presencial' : 'Vídeo',
            ),
            if (controller.presencial && local != null)
              DbluesAgendamentodetail(
                label: 'Local',
                value: local.address,
              ),
            DbluesAgendamentodetail(
              label: 'Data',
              value: controller.slot_data.value ?? '',
            ),
            DbluesAgendamentodetail(
              label: 'Horário',
              value: controller.slot_hora.value ?? '',
              showDivider: false,
            ),
          ],
        ),
      );
    });
  }
}
