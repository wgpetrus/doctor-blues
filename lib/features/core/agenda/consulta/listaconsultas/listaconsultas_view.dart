import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/helpers/snackbar_service.dart';
import 'package:doctorblues/core/widgets/buttons/dblues_button.dart';
import '../../agenda_model.dart';
import '../../agenda_helper.dart';
import '../detalheconsulta/detalheconsulta_view.dart';
import '../../widgets/consultamodal_widget.dart';
import '../../widgets/avaliacaosheet_widget.dart';
import 'listaconsultas_controller.dart';
import 'widgets/consultacard_widget.dart';
import 'widgets/consultaabas_widget.dart';

/// Lista de consultas do paciente com abas Futuras, Completas e Canceladas.
class ListaconsultasView extends StatelessWidget {
  const ListaconsultasView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ListaconsultasController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHead(),
                Obx(() {
                  final controller = Get.find<ListaconsultasController>();
                  final abaIndex = controller.aba_selecionada.value.index;
                  return DbluesConsultaabas(
                    selected: abaIndex,
                    onChanged: (index) => controller.selecionarAba(
                      ConsultaAba.values[index],
                    ),
                  );
                }),
                Expanded(child: _buildList()),
              ],
            ),
          ),
          const DbluesAvaliacaosheet(),
          Obx(_buildDialogo),
        ],
      ),
    );
  }

  Widget _buildHead() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s05,
        AppSpacing.s04,
      ),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Consultas',
            style: Get.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w600,
              letterSpacing: -0.16,
            ),
          ),
          const SizedBox(height: AppSpacing.s01),
          Text(
            'Acompanhe suas consultas',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return Obx(() {
      final controller = Get.find<ListaconsultasController>();
      final lista = controller.listaAtual;
      final aba = controller.aba_selecionada.value;
      final show_agendar = aba == ConsultaAba.futuras;

      return ListView(
        padding: EdgeInsets.zero,
        children: [
          if (lista.isEmpty) _buildEmpty(aba),
          for (final consulta in lista)
            DbluesConsultacard(
              consulta: consulta,
              showActions: show_agendar,
              onOpen: () => Get.to(
                () => DetalheconsultaView(consulta_id: consulta.id),
              ),
              onCancel: () => _onCancelar(consulta),
              onReschedule: () => controller.abrirDialogo(
                ConsultaDialogo.remarcar,
                consulta,
              ),
              onReview: aba == ConsultaAba.completas
                  ? () => controller.abrirAvaliacao(consulta)
                  : null,
            ),
          if (show_agendar) _buildAgendarButton(controller),
        ],
      );
    });
  }

  Widget _buildAgendarButton(ListaconsultasController controller) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s06,
        AppSpacing.s05,
        AppSpacing.s07,
      ),
      child: DbluesButton(
        label: 'Agendar nova consulta',
        icon: CarbonIcons.add,
        iconPosition: DbluesIconPosition.start,
        onPressed: controller.agendarNova,
      ),
    );
  }

  Widget _buildEmpty(ConsultaAba aba) {
    final titulo = switch (aba) {
      ConsultaAba.futuras => 'Nenhuma consulta futura',
      ConsultaAba.completas => 'Nenhuma consulta concluída',
      ConsultaAba.canceladas => 'Nenhuma consulta cancelada',
    };
    final subtitulo = aba == ConsultaAba.futuras
        ? 'Agende uma consulta para vê-la aqui.'
        : 'Suas consultas aparecerão nesta lista.';

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s08,
      ),
      child: Column(
        children: [
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: Get.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          Text(
            subtitulo,
            textAlign: TextAlign.center,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  void _onCancelar(ConsultaModel consulta) {
    final controller = Get.find<ListaconsultasController>();
    if (AgendaHelper.podeCancelar(consulta.inicio)) {
      controller.abrirDialogo(ConsultaDialogo.cancelar, consulta);
      return;
    }
    controller.abrirDialogo(ConsultaDialogo.cancelBloqueado, consulta);
  }

  Widget _buildDialogo() {
    final controller = Get.find<ListaconsultasController>();
    final tipo = controller.dialogo_aberto.value;
    final consulta = controller.consulta_dialogo.value;
    if (tipo == null || consulta == null) return const SizedBox.shrink();

    switch (tipo) {
      case ConsultaDialogo.cancelar:
        return DbluesConsultamodal(
          label: 'Consulta',
          title: 'Cancelar consulta',
          onClose: controller.fecharDialogo,
          acoes: [
            ConsultaModalAcao(
              label: 'Voltar',
              onTap: controller.fecharDialogo,
            ),
            ConsultaModalAcao(
              label: 'Confirmar',
              estilo: ConsultaModalEstilo.perigo,
              onTap: () {
                controller.confirmarCancelamento();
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
                const TextSpan(text: 'Tem certeza que deseja cancelar a consulta com '),
                TextSpan(
                  text: consulta.nome_medico,
                  style: Get.textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const TextSpan(text: '?'),
              ],
            ),
          ),
        );
      case ConsultaDialogo.cancelBloqueado:
        return DbluesConsultamodal(
          label: 'Consulta',
          title: 'Cancelamento não permitido',
          onClose: controller.fecharDialogo,
          acoes: [
            ConsultaModalAcao(
              label: 'Entendi',
              estilo: ConsultaModalEstilo.primario,
              onTap: controller.fecharDialogo,
            ),
          ],
          child: Text(
            'O cancelamento só é permitido com pelo menos 3 dias de antecedência.',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        );
      case ConsultaDialogo.remarcar:
        return DbluesConsultamodal(
          label: 'Consulta',
          title: 'Remarcar consulta',
          onClose: controller.fecharDialogo,
          acoes: [
            ConsultaModalAcao(
              label: 'Fechar',
              estilo: ConsultaModalEstilo.primario,
              onTap: controller.fecharDialogo,
            ),
          ],
          child: Text(
            'A remarcação está temporariamente indisponível. Em breve será possível remarcar diretamente pelo app.',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        );
    }
  }
}
