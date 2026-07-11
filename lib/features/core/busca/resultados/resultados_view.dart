import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../helpers/busca_model.dart';
import '../widgets/disponibilidadechip_widget.dart';
import '../widgets/profissionalcard_widget.dart';
import '../widgets/profissionalskeleton_widget.dart';
import 'resultados_controller.dart';

/// Tela de resultados da busca de profissionais.
class ResultadosView extends StatelessWidget {
  const ResultadosView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ResultadosController());

    return Scaffold(
      backgroundColor: AppColors.layer01,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(controller),
            _buildToolbar(controller),
            Expanded(child: Obx(() => _buildList(controller))),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ResultadosController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s04,
        vertical: AppSpacing.s05,
      ),
      color: AppColors.heroBg,
      child: Column(
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: controller.voltar,
                child: const Icon(
                  CarbonIcons.arrow_left,
                  size: 20,
                  color: AppColors.textOnColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s04),
          GestureDetector(
            onTap: () {
              controller.editarBusca();
              SnackbarService.emDesenvolvimento();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s05,
                vertical: AppSpacing.s04,
              ),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.textSecondary,
                    width: 2,
                  ),
                  left: BorderSide(
                    color: AppColors.textSecondary,
                    width: 2,
                  ),
                  right: BorderSide(
                    color: AppColors.textPrimary,
                    width: 2,
                  ),
                  bottom: BorderSide(
                    color: AppColors.textPrimary,
                    width: 2,
                  ),
                ),
                color: AppColors.layer01,
                boxShadow: AppShadows.dropdown,
              ),
              child: Row(
                children: [
                  const Icon(
                    CarbonIcons.search,
                    size: 20,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: AppSpacing.s03),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.especialidade.value.isEmpty
                              ? 'Ortopedista'
                              : controller.especialidade.value,
                          style: Get.textTheme.titleLarge?.copyWith(
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          controller.localizacao.value.isEmpty
                              ? 'Aldeota, Fortaleza - CE'
                              : controller.localizacao.value,
                          style: Get.textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar(ResultadosController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s04,
        vertical: AppSpacing.s03,
      ),
      decoration: BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Obx(
            () => Text(
              controller.is_loading.value
                  ? 'Buscando…'
                  : '${controller.total.value} profissionais',
              style: Get.textTheme.labelLarge?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              controller.abrirFiltros();
              SnackbarService.emDesenvolvimento();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.s04,
                vertical: AppSpacing.s02,
              ),
              decoration: BoxDecoration(
                color: AppColors.layer01,
                border: Border.all(color: AppColors.borderStrong),
                borderRadius: AppRadius.full,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    CarbonIcons.settings_adjust,
                    size: 16,
                    color: AppColors.textPrimary,
                  ),
                  const SizedBox(width: AppSpacing.s02),
                  Text(
                    'Filtros',
                    style: Get.textTheme.labelMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(ResultadosController controller) {
    if (controller.is_loading.value) {
      return ListView(
        children: const [
          DbluesProfissionalskeleton(),
          DbluesProfissionalskeleton(),
          DbluesProfissionalskeleton(),
          DbluesProfissionalskeleton(),
        ],
      );
    }

    return ListView.builder(
      itemCount: controller.provedores.length,
      itemBuilder: (context, index) {
        final p = controller.provedores[index];
        return _buildProviderCard(controller, p);
      },
    );
  }

  Widget _buildProviderCard(
    ResultadosController controller,
    ResultadoBuscaModel p,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColors.layer01,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.s04,
            AppSpacing.s05,
            AppSpacing.s04,
            AppSpacing.s05,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DbluesProfissionalcard(
                name: p.nome,
                role: p.especialidade,
                rating: p.nota,
                reviews: p.total_avaliacoes,
                photo: p.foto,
                address: p.endereco,
                distanceKm: p.distancia_km,
                highlights: p.destaques,
                telehealth: p.telemedicina,
                onTap: () => controller.abrirProfissional(p.id),
              ),
              const SizedBox(height: AppSpacing.s05),
              LayoutBuilder(
                builder: (context, constraints) {
                  final chip_width =
                      (constraints.maxWidth - AppSpacing.s03 * 3) / 4;
                  return Wrap(
                    spacing: AppSpacing.s03,
                    runSpacing: AppSpacing.s03,
                    children: p.disponibilidade.map((d) {
                      return SizedBox(
                        width: chip_width,
                        child: DbluesDisponibilidadechip(
                          day: d,
                          onTap: () => controller.abrirProfissional(p.id),
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.s04),
              GestureDetector(
                onTap: () => controller.abrirProfissional(p.id),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.s04),
                  decoration: BoxDecoration(
                    color: AppColors.layer01,
                    border: Border.all(color: AppColors.borderStrong),
                  ),
                  child: Text(
                    'Ver toda disponibilidade',
                    textAlign: TextAlign.center,
                    style: Get.textTheme.labelLarge?.copyWith(
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const ColoredBox(
          color: AppColors.bg,
          child: SizedBox(height: AppSpacing.s03, width: double.infinity),
        ),
      ],
    );
  }
}
