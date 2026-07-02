import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../data/mocks/busca_mock.dart';
import '../../../../data/models/busca_model.dart';
import '../home_controller.dart';

/// Painel de filtros da Home (disponibilidade + convênio).
class DbluesFilterpanel extends StatelessWidget {
  const DbluesFilterpanel({super.key});

  int _activeFilterCount(HomeController controller) =>
      (controller.quando_id.value != 'any' ? 1 : 0) +
      (controller.convenio_id.value != 'any' ? 1 : 0);

  String _filterSummaryLabel(HomeController controller) {
    if (_activeFilterCount(controller) == 0) return 'Filtrar resultados';
    final partes = <String>[
      if (controller.quando_id.value != 'any')
        filtrosQuandoMock
            .firstWhere((item) => item.id == controller.quando_id.value)
            .label,
      if (controller.convenio_id.value != 'any')
        filtrosConvenioMock
            .firstWhere((item) => item.id == controller.convenio_id.value)
            .label,
    ];
    return partes.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(
      () {
        final active_count = _activeFilterCount(controller);
        final summary_label = _filterSummaryLabel(controller);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: controller.alternarFiltro,
              child: Container(
                height: AppSizes.searchRowHeight,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
                decoration: BoxDecoration(
                  color: AppColors.layer01,
                  border: controller.filter_open.value
                      ? Border.all(color: AppColors.brand60, width: 2)
                      : Border(
                    bottom: BorderSide(color: AppColors.borderStrong),
                  ),
                ),
                child: Row(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        const Icon(
                          CarbonIcons.filter,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                        if (active_count > 0)
                          Positioned(
                            top: -AppSpacing.s02,
                            right: -AppSpacing.s02,
                            child: Container(
                              padding: const EdgeInsets.all(AppSpacing.s01),
                              constraints: const BoxConstraints(
                                minWidth: AppSizes.badgeMin,
                                minHeight: AppSizes.badgeMin,
                              ),
                              decoration: const BoxDecoration(
                                color: AppColors.brand60,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '$active_count',
                                textAlign: TextAlign.center,
                                style: Get.textTheme.labelSmall?.copyWith(
                                  color: AppColors.textOnColor,
                                  height: 1,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(width: AppSpacing.s03),
                    Expanded(
                      child: Text(
                        summary_label,
                        overflow: TextOverflow.ellipsis,
                        style: Get.textTheme.bodyMedium?.copyWith(
                          color: active_count > 0
                              ? AppColors.textPrimary
                              : AppColors.textPlaceholder,
                        ),
                      ),
                    ),
                    Icon(
                      controller.filter_open.value
                          ? CarbonIcons.chevron_up
                          : CarbonIcons.chevron_down,
                      size: 16,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
            if (controller.filter_open.value) _buildPanel(controller, active_count),
          ],
        );
      },
    );
  }

  Widget _buildPanel(HomeController controller, int active_count) {
    return Container(
      color: AppColors.layer01,
      constraints: const BoxConstraints(
        maxHeight: AppSizes.filterPanelMaxHeight,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.s03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildSection(
              label: 'Disponibilidade',
              options: filtrosQuandoMock,
              selectedId: controller.quando_id.value,
              onSelect: controller.selecionarQuando,
            ),
            const Divider(
              color: AppColors.borderSubtle,
              height: 1,
            ),
            const SizedBox(height: AppSpacing.s03),
            _buildSection(
              label: 'Convênio',
              options: filtrosConvenioMock,
              selectedId: controller.convenio_id.value,
              onSelect: controller.selecionarConvenio,
            ),
            if (active_count > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s05,
                  AppSpacing.s02,
                  AppSpacing.s05,
                  0,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: controller.limparFiltros,
                    child: Text(
                      'Limpar filtros',
                      style: Get.textTheme.labelLarge?.copyWith(
                        color: AppColors.brand60,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String label,
    required List<EspecialidadeModel> options,
    required String selectedId,
    required ValueChanged<String> onSelect,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s03),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.s05,
              AppSpacing.s03,
              AppSpacing.s05,
              AppSpacing.s02,
            ),
            child: Text(
              label.toUpperCase(),
              style: Get.textTheme.labelMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ),
          ...options.map((option) {
            final is_selected = option.id == selectedId;
            return GestureDetector(
              onTap: () => onSelect(option.id),
              child: Container(
                height: AppSizes.filterOptionHeight,
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s05),
                color: is_selected ? AppColors.brand10 : AppColors.layer01,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        option.label,
                        style: Get.textTheme.bodyMedium,
                      ),
                    ),
                    if (is_selected)
                      const Icon(
                        CarbonIcons.checkmark,
                        size: 16,
                        color: AppColors.brand60,
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
