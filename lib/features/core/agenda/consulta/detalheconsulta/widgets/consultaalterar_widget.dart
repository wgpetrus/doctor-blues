import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import 'package:doctorblues/app_theme.dart';
import 'package:doctorblues/core/helpers/snackbar_service.dart';
import '../detalheconsulta_controller.dart';

/// Bottom sheet para alterar consulta futura.
class DbluesConsultaalterar extends StatelessWidget {
  const DbluesConsultaalterar({super.key}); 

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<DetalheconsultaController>();

    return Obx(() {
      if (!controller.alterar_aberto.value) {
        return const SizedBox.shrink();
      }

      return Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: controller.fecharAlterar,
              child: const ColoredBox(
                color: AppColors.scrim,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Material(
              color: AppColors.layer01,
              elevation: 16,
              child: SafeArea(
                top: false,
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
                      GestureDetector(
                        onTap: controller.fecharAlterar,
                        child: const Align(
                          alignment: Alignment.centerLeft,
                          child: Icon(
                            CarbonIcons.close,
                            size: 24,
                            color: AppColors.iconSecondary,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s04),
                      Text(
                        'Alterar consulta',
                        style: Get.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.s05),
                      _buildGhostButton(
                        label: 'Buscar outro horário',
                        onTap: () {
                          controller.buscarOutroHorario();
                          SnackbarService.emDesenvolvimento();
                        },
                      ),
                      const SizedBox(height: AppSpacing.s03),
                      _buildGhostButton(
                        label: 'Cancelar consulta',
                        onTap: () {
                          controller.cancelarConsulta();
                          SnackbarService.emDesenvolvimento();
                        },
                      ),
                      const SizedBox(height: AppSpacing.s03),
                      _buildPrimaryButton(
                        label: 'Manter consulta',
                        onTap: controller.fecharAlterar,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildGhostButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.layer01,
          border: Border.all(color: AppColors.borderStrong),
        ),
        child: Text(
          label,
          style: Get.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPrimaryButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        color: AppColors.brand60,
        child: Text(
          label,
          style: Get.textTheme.labelLarge?.copyWith(
            color: AppColors.textOnColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
