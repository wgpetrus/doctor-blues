import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../app_theme.dart';
import 'meuguia_controller.dart';
import 'meuguia_helper.dart';
import 'meuguia_model.dart';
import 'widgets/guiaitem_widget.dart';

/// Tela Meu Guia — rotina diária do paciente com medicamentos e itens.
class MeuguiaView extends StatelessWidget {
  const MeuguiaView({super.key});

  @override 
  Widget build(BuildContext context) {
    final controller = Get.find<MeuguiaController>();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(controller),
            _buildDaystrip(controller),
            Expanded(child: _buildContent(controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(MeuguiaController controller) {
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
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meu Guia',
                  style: Get.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.2,
                  ),
                ),
                Obx(
                  () => Text(
                    controller.subtitulo_head,
                    style: Get.textTheme.bodySmall?.copyWith(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: controller.abrirSheet,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.brand60,
              ),
              child: const Icon(
                CarbonIcons.add,
                size: 20,
                color: AppColors.textOnColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDaystrip(MeuguiaController controller) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s05,
        vertical: AppSpacing.s04,
      ),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Obx(
        () => Row(
          children: List.generate(controller.semana.length, (index) {
            final dia = controller.semana[index];
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index < controller.semana.length - 1
                      ? AppSpacing.s02
                      : 0,
                ),
                child: _buildDia(
                  dia_semana: MeuguiaHelper.rotuloDia(dia),
                  dia: dia.day,
                  is_hoje: index == controller.indice_hoje,
                  is_ativo: index == controller.indice_selecionado.value,
                  onTap: () => controller.selecionarDia(index),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildDia({
    required String dia_semana,
    required int dia,
    required VoidCallback onTap,
    required bool is_hoje,
    required bool is_ativo,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s03),
        decoration: BoxDecoration(
          color: is_ativo ? AppColors.brand60 : AppColors.layer01,
          border: Border.all(
            color: is_ativo
                ? AppColors.brand60
                : (is_hoje ? AppColors.brand40 : AppColors.borderSubtle),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              dia_semana,
              style: Get.textTheme.labelSmall?.copyWith(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.4,
                color: is_ativo
                    ? AppColors.textOnColor.withValues(alpha: 0.8)
                    : (is_hoje
                        ? AppColors.brand60
                        : AppColors.textSecondary),
              ),
            ),
            const SizedBox(height: AppSpacing.s01),
            Text(
              '$dia',
              style: Get.textTheme.titleMedium?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color:
                    is_ativo ? AppColors.textOnColor : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(MeuguiaController controller) {
    return Obx(() {
      if (controller.total_itens == 0) {
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s05,
            vertical: AppSpacing.s08,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                CarbonIcons.calendar,
                size: 40,
                color: AppColors.iconSecondary,
              ),
              const SizedBox(height: AppSpacing.s03),
              Text(
                'Nada planejado',
                style: Get.textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.s03),
              Text(
                'Toque em + para adicionar um item ao seu guia.',
                textAlign: TextAlign.center,
                style: Get.textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        );
      }

      return SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppSpacing.s07),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (controller.meds_do_dia.isNotEmpty) ...[
              _buildSecao(
                'Medicamentos (${controller.meds_do_dia.length})',
                '${controller.meds_concluidos} de ${controller.meds_do_dia.length} concluídos',
              ),
              _buildItemList(controller, controller.meds_do_dia),
            ],
            if (controller.rotina_do_dia.isNotEmpty) ...[
              _buildSecao(
                'Minha rotina (${controller.rotina_do_dia.length})',
                '${controller.rotina_concluidos} de ${controller.rotina_do_dia.length} concluídos',
              ),
              _buildItemList(controller, controller.rotina_do_dia),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildSecao(String label, String count) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s05,
        AppSpacing.s06,
        AppSpacing.s05,
        AppSpacing.s03,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            label.toUpperCase(),
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.66,
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          Text(
            count,
            style: Get.textTheme.labelSmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppColors.brand60,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemList(MeuguiaController controller, List<MeuguiaItemModel> itens) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
      child: Column(
        children: [
          for (var i = 0; i < itens.length; i++)
            Padding(
              padding: EdgeInsets.only(
                bottom: i < itens.length - 1 ? AppSpacing.s03 : 0,
              ),
              child: DbluesGuiaitem(
                item: itens[i],
                is_concluido: controller.estaConcluido(itens[i].id),
                on_toggle: () => controller.alternarComplet(itens[i].id),
              ),
            ),
        ],
      ),
    );
  }
}
