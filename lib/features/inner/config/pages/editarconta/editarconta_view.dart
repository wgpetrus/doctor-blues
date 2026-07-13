import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../../core/widgets/navigation/dblues_appbar.dart';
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
            DbluesAppBar.padrao(
              titulo: 'Conta',
              on_voltar: controller.voltar,
            ),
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

  Widget _buildSaveBar(EditarcontaController controller) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.s05),
      decoration: const BoxDecoration(
        color: AppColors.layer01,
        border: Border(top: BorderSide(color: AppColors.borderSubtle)),
      ),
      child: Obx(
        () => DbluesButton(
          label: controller.is_salvo.value ? 'Salvo!' : 'Salvar',
          variant: DbluesButtonVariant.primario,
          on_pressed: controller.salvar,
        ),
      ),
    );
  }
}
