import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../../../core/widgets/feedback/dblues_rating.dart';
import '../../agenda/agendamento/agendamento_controller.dart';
import '../../agenda/agendamento/widgets/confirmarhorario_widget.dart';
import '../../agenda/agendamento/widgets/consultaagendada_widget.dart';
import 'detalhesmedico_controller.dart';
import '../medico_model.dart';
import 'widgets/medicoavatar_widget.dart';
import 'widgets/medicoinfoitem_widget.dart';
import 'widgets/medicophoto_widget.dart';
import 'widgets/medicoavaliacao_widget.dart';
import 'widgets/medicosection_widget.dart';
import 'widgets/medicotipoatendimento_widget.dart';
import 'widgets/medicohorario_widget.dart';
import 'widgets/medicotoggle_widget.dart';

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
                    _buildSobre(perfil),
                    _buildAgendar(agendamentoController, medicoController, perfil),
                    _buildFotos(perfil),
                    _buildAvaliacoes(medicoController, perfil),
                  ],
                ),
              ),
            ),
            Obx(() => agendamentoController.slot_aberto
                ? const DbluesConfirmarhorario()
                : const SizedBox.shrink()),
            Obx(() => agendamentoController.agendado.value
                ? const DbluesConsultaagendada()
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
    final multiplos = perfil.locations.length > 1;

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
                : perfil.locations.first.address,
            subLabel: multiplos
                ? 'Ver ${perfil.locations.length} endereços'
                : null,
            trailing: const Icon(
              CarbonIcons.chevron_right,
              size: 16,
              color: AppColors.iconSecondary,
            ),
          ),
          Obx(
            () => controller.telehealth.value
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

  Widget _buildSobre(MedicoModel perfil) {
    return DbluesMedicosection(
      title: 'Sobre',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            perfil.bio,
            style: Get.textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
          const SizedBox(height: AppSpacing.s06),
          _buildAboutBlock(
            title: 'Formação',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: perfil.education
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s02),
                      child: Text(
                        '• $item',
                        style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          _buildAboutBlock(
            title: 'Nome do consultório',
            child: Text(
              perfil.practiceNames.join(', '),
              style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
          if (perfil.hospitalAffiliations.isNotEmpty)
            _buildAboutBlock(
              title: 'Hospitais afiliados',
              child: Text(
                perfil.hospitalAffiliations.join(', '),
                style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
              ),
            ),
          _buildAboutBlock(
            title: 'Certificações',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: perfil.boardCertifications
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.s02),
                      child: Text(
                        '• $item',
                        style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          _buildAboutBlock(
            title: 'Idiomas falados',
            child: Text(
              perfil.languages.join(', '),
              style: Get.textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutBlock({required String title, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Get.textTheme.titleLarge?.copyWith(
              color: AppColors.textSecondary,
              letterSpacing: 0.6,
            ),
          ),
          const SizedBox(height: AppSpacing.s03),
          child,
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
              videoEnabled: medicoController.telehealth.value,
            ),
          ),
          const SizedBox(height: AppSpacing.s05),
          Obx(() {
            if (!agendamentoController.presencial) return const SizedBox.shrink();
            return _buildLocalCard(
                agendamentoController, medicoController, perfil);
          }),
          ...perfil.slots.map(
              (grupo) => _buildGrupoHorarios(agendamentoController, grupo)),
        ],
      ),
    );
  }

  Widget _buildLocalCard(
    AgendamentoController agendamentoController,
    DetalhesmedicoController medicoController,
    MedicoModel perfil,
  ) {
    final local = medicoController.local_atual;
    if (local == null) return const SizedBox.shrink();

    final multiplos = perfil.locations.length > 1;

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
                        local.address,
                        style: Get.textTheme.labelLarge,
                      ),
                      if (multiplos)
                        Text(
                          '${perfil.locations.length - 1} outro${perfil.locations.length > 2 ? 's' : ''} endereço${perfil.locations.length > 2 ? 's' : ''}',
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
                for (var i = 0; i < perfil.locations.length; i++)
                  GestureDetector(
                    onTap: () {
                      medicoController.selecionarLocal(i);
                      agendamentoController.selecionarLocal(
                          i, perfil.locations[i].address);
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
                        '${perfil.locations[i].label} — ${perfil.locations[i].address}',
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

  Widget _buildGrupoHorarios(
    AgendamentoController agendamentoController,
    GrupoHorarioModel grupo,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s06),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            grupo.date,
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
                children: grupo.times.map((hora) {
                  return SizedBox(
                    width: (constraints.maxWidth - spacing * (columns - 1)) /
                        columns,
                    child: DbluesMedicohorario(
                      time: hora,
                      onTap: () => agendamentoController
                          .selecionarHorario(grupo.date, hora),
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
        itemCount: perfil.photoCount,
        itemBuilder: (_, __) => const DbluesMedicophoto(),
      ),
    );
  }

  Widget _buildAvaliacoes(
    DetalhesmedicoController controller,
    MedicoModel perfil,
  ) {
    return DbluesMedicosection(
      title: 'O que os pacientes dizem',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildRatingSummary(controller, perfil),
          const SizedBox(height: AppSpacing.s06),
          Obx(
            () {
              final avaliacoes = controller.avaliacoes_visiveis;
              return Column(
                children: avaliacoes
                    .map(
                      (review) => Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.s04),
                        child: DbluesMedicoavaliacao(
                          author: review.author,
                          date: review.date,
                          rating: review.rating,
                          comment: review.comment,
                          verified: review.verified,
                        ),
                      ),
                    )
                    .toList(),
              );
            },
          ),
          Obx(() {
            if (controller.avaliacoes_abertas.value ||
                perfil.reviews.length <= 3) {
              return const SizedBox.shrink();
            }

            return GestureDetector(
              onTap: controller.expandirAvaliacoes,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.s04),
                decoration: BoxDecoration(
                  color: AppColors.layer01,
                  border: Border.all(color: AppColors.borderStrong),
                ),
                child: Text(
                  'Ver todas as ${controller.total_avaliacoes.value} avaliações',
                  textAlign: TextAlign.center,
                  style: Get.textTheme.labelLarge,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRatingSummary(
    DetalhesmedicoController controller,
    MedicoModel perfil,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      color: AppColors.layer02,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Obx(
            () => Column(
              children: [
                Text(
                  controller.nota.value.toStringAsFixed(1),
                  style: Get.textTheme.displayLarge?.copyWith(
                    fontSize: 40,
                    fontWeight: FontWeight.w300,
                    height: 1,
                  ),
                ),
                DbluesRating(value: controller.nota.value, size: 16),
                Text(
                  '${controller.total_avaliacoes.value} avaliações',
                  style: Get.textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.s06),
          Expanded(
            child: Column(
              children: [
                _buildBreakdownRow(
                  'Tempo de espera',
                  perfil.waitTimeRating,
                ),
                const SizedBox(height: AppSpacing.s04),
                _buildBreakdownRow(
                  'Atendimento',
                  perfil.bedsideRating,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreakdownRow(String label, double value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Get.textTheme.bodySmall),
        Row(
          children: [
            Text(
              value.toStringAsFixed(1),
              style: Get.textTheme.labelMedium,
            ),
            const SizedBox(width: AppSpacing.s02),
            DbluesRating(value: value),
          ],
        ),
      ],
    );
  }
}
