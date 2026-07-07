import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';
import '../../../../app_theme.dart';
import '../../../../core/helpers/snackbar_service.dart';
import '../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../core/widgets/inputs/dblues_modeswitch.dart';
import '../home_controller.dart';
import 'painelfiltros_widget.dart';

/// Switcher (local/online) + campo de busca + filtros + CTA da Home.
class DbluesCardbusca extends StatelessWidget {
  const DbluesCardbusca({super.key});

  static const _modos = [
    DbluesModeswitch(label: 'No local', icon: CarbonIcons.health_cross),
    DbluesModeswitch(label: 'Online', icon: CarbonIcons.video_chat),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DbluesModeSwitch(
            items: _modos,
            selectedIndex: controller.modo_index.value,
            onChanged: controller.alternarModo,
          ),
          Container(
            decoration: BoxDecoration(
              color: AppColors.layer01,
              boxShadow: AppShadows.dropdown,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(
                  onTap: () {
                    controller.abrirBusca();
                    SnackbarService.emDesenvolvimento();
                  },
                  child: Container(
                    height: AppSizes.searchRowHeight,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.s05,
                    ),
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AppColors.borderStrong),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          CarbonIcons.search,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(width: AppSpacing.s03),
                        Expanded(
                          child: Text(
                            'Buscar especialidade, sintoma ou local',
                            style: Get.textTheme.bodyMedium?.copyWith(
                              color: AppColors.textPlaceholder,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const DbluesPainelfiltros(),
              ],
            ),
          ),
          DbluesButton(
            label: 'Ver resultados',
            icon: CarbonIcons.arrow_right,
            iconPosition: DbluesIconPosition.end,
            onPressed: () {
              controller.verResultados();
              SnackbarService.emDesenvolvimento();
            },
          ),
        ],
      ),
    );
  }
}
