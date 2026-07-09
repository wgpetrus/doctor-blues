import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import '../../../agenda/agendamento/agendamento_controller.dart';
import '../detalhesmedico_controller.dart';
import '../../medico_model.dart';

/// Card de seleção de local de atendimento.
class DbluesMedicolocalcard extends StatelessWidget {
  const DbluesMedicolocalcard({
    super.key,
    required this.agendamentoController,
    required this.medicoController,
    required this.perfil,
  });

  final AgendamentoController agendamentoController;
  final DetalhesmedicoController medicoController;
  final MedicoModel perfil;

  @override
  Widget build(BuildContext context) {
    final local = medicoController.local_atual;
    if (local == null) return const SizedBox.shrink();

    final multiplos = perfil.consultorios.length > 1;

    return Column(
      children: [
        GestureDetector(
          onTap: multiplos ? medicoController.alternarLocais : null,
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.s04),
            margin: const EdgeInsets.only(bottom: AppSpacing.s05),
            decoration: BoxDecoration(
              color: AppColors.layer01,
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        local.endereco,
                        style: Get.textTheme.labelLarge,
                      ),
                      if (multiplos)
                        Text(
                          '${perfil.consultorios.length - 1} outro${perfil.consultorios.length > 2 ? 's' : ''} endereço${perfil.consultorios.length > 2 ? 's' : ''}',
                          style: Get.textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
                if (multiplos)
                  Obx(
                    () => Icon(
                      medicoController.locais_abertos.value
                          ? CarbonIcons.chevron_up
                          : CarbonIcons.chevron_down,
                      size: 16,
                      color: AppColors.iconSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ),
        Obx(() {
          if (!medicoController.locais_abertos.value || !multiplos) {
            return const SizedBox.shrink();
          }

          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.s05),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              children: [
                for (var i = 0; i < perfil.consultorios.length; i++)
                  GestureDetector(
                    onTap: () {
                      medicoController.selecionarLocal(i);
                      agendamentoController.selecionarLocal(
                          i, perfil.consultorios[i].endereco);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppSpacing.s04),
                      decoration: BoxDecoration(
                        color: AppColors.layer01,
                        border: i > 0
                            ? const Border(
                                top: BorderSide(color: AppColors.borderSubtle),
                              )
                            : null,
                      ),
                      child: Text(
                        '${perfil.consultorios[i].label} — ${perfil.consultorios[i].endereco}',
                        style: Get.textTheme.bodySmall,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
