import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../../../core/widgets/feedback/dblues_rating.dart';
import '../../../../core/widgets/modals/dblues_modal.dart';
import '../../agenda/agendamento/agendamento_controller.dart';
import '../../agenda/agendamento/widgets/agendamentodetail_widget.dart';
import 'detalhesmedico_controller.dart';
import '../medico_model.dart';
import 'widgets/medicoavatar_widget.dart';
import 'widgets/medicoinfoitem_widget.dart';
import 'widgets/medicophoto_widget.dart';
import 'widgets/medicosection_widget.dart';
import 'widgets/medicotipoatendimento_widget.dart';
import 'widgets/medicotoggle_widget.dart';
import 'widgets/medicolocalcard_widget.dart';
import 'widgets/medicogrupohorarios_widget.dart';
import 'widgets/medicosobre_widget.dart';
import 'widgets/medicoavaliacoes_widget.dart';

/// Tela de detalhes do médico com agendamento inline.
class DetalhesmedicoView extends StatelessWidget {
  const DetalhesmedicoView({super.key, required this.medico_id});

  final String medico_id;

  @override
  Widget build(BuildContext context) {
    final medicoController =
        Get.put(DetalhesmedicoController(medico_id: medico_id));
    final agendamentoController = Get.put(
      AgendamentoController(
        medico_id: medico_id,
        medico_nome: medicoController.nome.value,
      ),
    );

    return Obx(() {
      final perfil = medicoController.medico.value;
      if (perfil == null) {
        return const Scaffold(
          backgroundColor: AppColors.bg,
          body: SizedBox.shrink(),
        );
      }

      return Scaffold(
        backgroundColor: AppColors.bg,
        body: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: AppSpacing.s07),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHero(medicoController),
                    _buildIntro(medicoController),
                    _buildInfo(medicoController, perfil),
                    DbluesMedicosobre(perfil: perfil),
                    _buildAgendar(agendamentoController, medicoController, perfil),
                    _buildFotos(perfil),
                    DbluesMedicoavaliacoes(controller: medicoController, perfil: perfil),
                  ],
                ),
              ),
            ),
            Obx(() => agendamentoController.slot_aberto
                ? _buildConfirmarHorario(agendamentoController)
                : const SizedBox.shrink()),
            Obx(() => agendamentoController.agendado.value
                ? _buildConsultaAgendada(agendamentoController)
                : const SizedBox.shrink()),
          ],
        ),
      );
    });
  }

  Widget _buildHero(DetalhesmedicoController controller) {
    return Container(
      color: AppColors.layer01,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s04,
        AppSpacing.s05,
        AppSpacing.s05,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: controller.voltar,
                child: const Icon(
                  CarbonIcons.arrow_left,
                  size: 20,
                  color: AppColors.iconPrimary,
                ),
              ),
              Row(
                children: [
                  Obx(
                    () => GestureDetector(
                      onTap: controller.alternarFavorito,
                      child: Icon(
                        controller.favorito.value
                            ? CarbonIcons.favorite_filled
                            : CarbonIcons.favorite,
                        size: 20,
                        color: AppColors.iconPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s04),
                  GestureDetector(
                    onTap: SnackbarService.emDesenvolvimento,
                    child: Row(
                      children: [
                        const Icon(
                          CarbonIcons.share,
                          size: 16,
                          color: AppColors.brand60,
                        ),
                        const SizedBox(width: AppSpacing.s02),
                        Text(
                          'Compartilhar',
                          style: Get.textTheme.labelLarge?.copyWith(
                            color: AppColors.brand60,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s05),
          Obx(
            () => DbluesMedicoavatar(
              photo: controller.foto.value,
              name: controller.nome.value,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntro(DetalhesmedicoController controller) {
    return Container(
      color: AppColors.layer01,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s02,
        AppSpacing.s05,
        AppSpacing.s06,
      ),
      child: Column(
        children: [
          Obx(
            () => Text(
              controller.nome.value,
              textAlign: TextAlign.center,
              style: Get.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w600,
                height: 1.25,
              ),
            ),
          ),
          Obx(
            () => Text(
              controller.especialidade.value,
              style: Get.textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.s04),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DbluesRating(value: controller.nota.value, size: 13),
                const SizedBox(width: AppSpacing.s02),
                Text(
                  controller.nota.value.toStringAsFixed(2),
                  style: Get.textTheme.labelLarge,
                ),
                const SizedBox(width: AppSpacing.s02),
                Text(
                  '(${controller.total_avaliacoes.value} avaliações)',
                  style: Get.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(DetalhesmedicoController controller, MedicoModel perfil) {
    final multiplos = perfil.consultorios.length > 1;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(top: BorderSide(color: AppColors.bg, width: 8)),
      ),
      child: Column(
        children: [
          DbluesMedicoinfoitem(
            showTopBorder: false,
            icon: CarbonIcons.location,
            label: multiplos
                ? 'Múltiplos consultórios'
                : perfil.consultorios.first.endereco,
            subLabel: multiplos
                ? 'Ver ${perfil.consultorios.length} endereços'
                : null,
            trailing: const Icon(
              CarbonIcons.chevron_right,
              size: 16,
              color: AppColors.iconSecondary,
            ),
          ),
          Obx(
            () => controller.telemedicina.value
                ? const DbluesMedicoinfoitem(
                    icon: CarbonIcons.video_chat,
                    label: 'Também atende por vídeo',
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildAgendar(
    AgendamentoController agendamentoController,
    DetalhesmedicoController medicoController,
    MedicoModel perfil,
  ) {
    return DbluesMedicosection(
      title: 'Agendar horário',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Obx(
            () => DbluesMedicotoggle(
              value: agendamentoController.is_novo.value,
              onChanged: agendamentoController.alternarNovo,
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          Obx(
            () => DbluesMedicotipoatendimento(
              selectedIndex: agendamentoController.tipo_index.value,
              onChanged: agendamentoController.selecionarTipo,
              presencialIcon: CarbonIcons.location,
              videoIcon: CarbonIcons.video_chat,
              videoEnabled: medicoController.telemedicina.value,
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          Obx(() {
            if (!agendamentoController.presencial) return const SizedBox.shrink();
            return DbluesMedicolocalcard(
              agendamentoController: agendamentoController,
              medicoController: medicoController,
              perfil: perfil,
            );
          }),
          ...perfil.horarios.map(
              (grupo) => DbluesMedicogrupohorarios(
                  agendamentoController: agendamentoController, grupo: grupo)),
        ],
      ),
    );
  }

  Widget _buildConfirmarHorario(AgendamentoController controller) {
    final local = controller.local_endereco.value;

    return DbluesModal(
      label: 'Agendamento',
      title: 'Confirmar horário',
      on_close: controller.cancelarHorario,
      acoes: [
        DbluesModalAction(
          label: 'Cancelar',
          on_tap: controller.cancelarHorario,
        ),
        DbluesModalAction(
          label: 'Confirmar',
          estilo: DbluesModalActionStyle.primario,
          on_tap: controller.confirmarHorario,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DbluesAgendamentodetail(
            label: 'Médico',
            value: controller.medico_nome,
          ),
          DbluesAgendamentodetail(
            label: 'Tipo',
            value: controller.presencial ? 'Presencial' : 'Vídeo',
          ),
          if (controller.presencial && local != null)
            DbluesAgendamentodetail(
              label: 'Local',
              value: local,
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
  }

  Widget _buildConsultaAgendada(AgendamentoController controller) {
    return DbluesModal(
      label: 'Agendamento',
      title: 'Consulta agendada',
      on_close: controller.fecharAgendado,
      acoes: [
        DbluesModalAction(
          label: 'Ver agenda',
          estilo: DbluesModalActionStyle.primario,
          on_tap: controller.verAgenda,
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
    );
  }

  Widget _buildFotos(MedicoModel perfil) {
    return DbluesMedicosection(
      title: 'Fotos',
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: AppSpacing.s03,
          mainAxisSpacing: AppSpacing.s03,
        ),
        itemCount: perfil.total_fotos,
        itemBuilder: (_, __) => const DbluesMedicophoto(),
      ),
    );
  }
}
