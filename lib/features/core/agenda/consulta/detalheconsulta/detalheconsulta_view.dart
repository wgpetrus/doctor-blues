import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/helpers/snackbar_service.dart';
import 'package:doctorblues/core/widgets/buttons/dblues_button.dart';
import 'package:doctorblues/core/widgets/modals/dblues_bottomsheet.dart';
import '../consulta_model.dart';
import '../../helpers/agenda_helper.dart';
import 'detalheconsulta_controller.dart';
import 'package:doctorblues/data/mocks/consultas_mock.dart';
import 'widgets/consultachecklist_widget.dart';
import 'widgets/consultarecomendacoes_widget.dart';
import 'widgets/consultaconvenio_widget.dart';
import 'widgets/consultamap_widget.dart';
import 'widgets/consultaacoesrapidas_widget.dart';

/// Detalhe de uma consulta do paciente.
class DetalheconsultaView extends StatelessWidget {
  const DetalheconsultaView({super.key, required this.consulta_id});

  final String consulta_id;

  @override
  Widget build(BuildContext context) {
    Get.put(DetalheconsultaController(consulta_id: consulta_id));

    return Obx(() {
      final controller = Get.find<DetalheconsultaController>();
      final consulta = controller.consulta.value;
      if (consulta == null) {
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeroIntro(controller, consulta),
                    if (controller.is_futura) _buildChecklistSection(),
                    _buildSection(
                      title: 'Convênio',
                      child: const DbluesConsultaconvenio(),
                    ),
                    _buildSection(
                      title: 'O que saber antes de chegar',
                      subtitle: 'Recomendações do DoctorBlues',
                      child: const DbluesConsultarecomendacoes(),
                    ),
                    if (consulta.tipo == ConsultaTipo.presencial)
                      _buildSection(
                        title: 'Informações do consultório',
                        child: const DbluesConsultamap(),
                      ),
                    const SizedBox(height: AppSpacing.s07),
                  ],
                ),
              ),
            ),
            _buildAlterarSheet(controller),
          ],
        ),
      );
    });
  }

  Widget _buildHeroIntro(
    DetalheconsultaController controller,
    ConsultaModel consulta,
  ) {
    final titulo = controller.is_futura
        ? 'Sua próxima consulta com'
        : 'Sua consulta com';
    final tipoLabel = consulta.tipo == ConsultaTipo.online
        ? 'Atendimento online'
        : 'Presencial';

    return Container(
      color: AppColors.layer01,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s04,
        AppSpacing.s05,
        AppSpacing.s06,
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
              GestureDetector(
                onTap: SnackbarService.emDesenvolvimento,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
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
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s05),
          _buildAvatar(consulta),
          const SizedBox(height: AppSpacing.s05),
          Text(
            '$titulo\n${consulta.nome_medico}',
            textAlign: TextAlign.center,
            style: Get.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.25,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          Text(
            AgendaHelper.formatarQuandoCompleto(consulta.inicio),
            textAlign: TextAlign.center,
            style: Get.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSpacing.s02),
          Text(
            '${consulta.servico} · $tipoLabel',
            textAlign: TextAlign.center,
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          _buildQuickActions(controller, consulta),
        ],
      ),
    );
  }

  Widget _buildAvatar(ConsultaModel consulta) {
    final foto = consulta.foto;
    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        color: AppColors.brand10,
        borderRadius: BorderRadius.circular(AppSpacing.s05),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 3,
            offset: Offset(0, 1),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: foto != null && foto.isNotEmpty
          ? Image.network(
              foto,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  _buildInitials(consulta.nome_medico),
            )
          : _buildInitials(consulta.nome_medico),
    );
  }

  Widget _buildInitials(String nome) {
    return Center(
      child: Text(
        AgendaHelper.iniciais(nome),
        style: Get.textTheme.headlineMedium?.copyWith(
          color: AppColors.brand70,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildQuickActions(
    DetalheconsultaController controller,
    ConsultaModel consulta,
  ) {
    final isOnline = consulta.tipo == ConsultaTipo.online;

    final acoes = <Widget>[
      DbluesConsultaacoesrapidas(
        icon: CarbonIcons.phone,
        label: 'Ligar para a clínica',
        onTap: SnackbarService.emDesenvolvimento,
      ),
      DbluesConsultaacoesrapidas(
        icon: CarbonIcons.calendar_add,
        label: 'Adicionar à agenda',
        onTap: SnackbarService.emDesenvolvimento,
      ),
      DbluesConsultaacoesrapidas(
        icon: isOnline ? CarbonIcons.video : CarbonIcons.map,
        label: isOnline ? 'Entrar na sala' : 'Como chegar',
        onTap: SnackbarService.emDesenvolvimento,
      ),
      if (controller.is_futura)
        DbluesConsultaacoesrapidas(
          icon: CarbonIcons.edit,
          label: 'Alterar consulta',
          onTap: controller.alternarAlterar,
        ),
    ];

    return Row(
      children: [
        for (var i = 0; i < acoes.length; i++) ...[
          if (i > 0) const SizedBox(width: AppSpacing.s03),
          Expanded(child: acoes[i]),
        ],
      ],
    );
  }

  Widget _buildChecklistSection() {
    return _buildSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Prepare-se para a consulta',
            style: Get.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: AppSpacing.s02),
          Text(
            'Preencha seus dados online para a clínica se preparar para o seu atendimento.',
            style: Get.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          DbluesConsultachecklist(itens: consultaChecklistMock),
        ],
      ),
    );
  }

  Widget _buildSection({
    String? title,
    String? subtitle,
    required Widget child,
  }) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(
          top: BorderSide(color: AppColors.bg, width: AppSpacing.s03),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s06,
        AppSpacing.s05,
        AppSpacing.s06,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title,
              style: Get.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 17,
                letterSpacing: -0.17,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.s02),
              Text(
                subtitle,
                style: Get.textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: AppSpacing.s05),
          ],
          child,
        ],
      ),
    );
  }

  Widget _buildAlterarSheet(DetalheconsultaController controller) {
    return DbluesBottomSheet(
      esta_aberto: controller.alterar_aberto.value,
      on_close: controller.fecharAlterar,
      titulo: 'Alterar consulta',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.s05,
          AppSpacing.s05,
          AppSpacing.s05,
          AppSpacing.s06,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DbluesButton(
              label: 'Buscar outro horário',
              variant: DbluesButtonVariant.fantasma,
              on_pressed: () {
                controller.buscarOutroHorario();
                SnackbarService.emDesenvolvimento();
              },
            ),
            const SizedBox(height: AppSpacing.s03),
            DbluesButton(
              label: 'Cancelar consulta',
              variant: DbluesButtonVariant.fantasma,
              on_pressed: () {
                controller.cancelarConsulta();
                SnackbarService.emDesenvolvimento();
              },
            ),
            const SizedBox(height: AppSpacing.s03),
            DbluesButton(
              label: 'Manter consulta',
              variant: DbluesButtonVariant.primario,
              on_pressed: controller.fecharAlterar,
            ),
          ],
        ),
      ),
    );
  }
}
