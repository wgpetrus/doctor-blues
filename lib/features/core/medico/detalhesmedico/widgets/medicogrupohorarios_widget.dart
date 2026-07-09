import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:doctorblues/app_theme.dart';
import '../../../agenda/agendamento/agendamento_controller.dart';
import 'medicohorario_widget.dart';
import '../../medico_model.dart';

/// Grupo de horários por data para agendamento.
class DbluesMedicogrupohorarios extends StatelessWidget {
  const DbluesMedicogrupohorarios({
    super.key,
    required this.agendamentoController,
    required this.grupo,
  });

  final AgendamentoController agendamentoController;
  final GrupoHorarioModel grupo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            grupo.data,
            style: Get.textTheme.labelLarge,
          ),
          const SizedBox(height: AppSpacing.s04),
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = AppSpacing.s03;
              const min_width = 88.0;
              final columns =
                  ((constraints.maxWidth + spacing) / (min_width + spacing))
                      .floor()
                      .clamp(2, 4);

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: grupo.horarios.map((hora) {
                  return SizedBox(
                    width: (constraints.maxWidth - spacing * (columns - 1)) /
                        columns,
                    child: DbluesMedicohorario(
                      time: hora,
                      onTap: () => agendamentoController
                          .selecionarHorario(grupo.data, hora),
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
