import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import 'editarconta_controller.dart';
import 'widgets/editarcontaform_widget.dart';

/// Tela de edicao de dados da conta.
class EditarcontaView extends StatelessWidget {
  const EditarcontaView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(EditarcontaController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(controller),
            const Expanded(
              child: SingleChildScrollView(
                child: DbluesEditarcontaForm(),
              ),
            ),
            _buildSaveBar(controller),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(EditarcontaController controller) {
    return Container(
      height: AppSizes.headerHeight,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(bottom: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: controller.voltar,
            child: const Icon(
              CarbonIcons.arrow_left,
              size: 20,
              color: AppColors.iconPrimary,
            ),
          ),
          Expanded(
            child: Text(
              'Conta',
              textAlign: TextAlign.center,
              style: Get.textTheme.titleLarge,
            ),
          ),
          const SizedBox(width: AppSizes.appBarSpacing),
        ],
      ),
    );
  }

  Widget _buildSaveBar(EditarcontaController controller) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Obx(
        () => GestureDetector(
          onTap: controller.salvar,
          child: Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 48),
            alignment: Alignment.center,
            color: AppColors.brand60,
            child: Text(
              controller.is_salvo.value ? 'Salvo!' : 'Salvar',
              style: Get.textTheme.titleMedium?.copyWith(
                color: AppColors.textOnColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
