import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../../app_theme.dart';
import '../editarconta_controller.dart';

/// Formulario de edicao de conta.
class DbluesEditarcontaForm extends StatelessWidget {
  const DbluesEditarcontaForm({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditarcontaController>();

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildPhoto(controller),
          const SizedBox(height: AppSpacing.s05),
          _buildField('Nome', controller.nome_controller),
          const SizedBox(height: AppSpacing.s05),
          _buildReadonlyField('E-mail', controller.email),
          const SizedBox(height: AppSpacing.s05),
          _buildSenhaField(controller),
          const SizedBox(height: AppSpacing.s05),
          _buildField('Telefone', controller.phone_controller, type: TextInputType.phone),
          const SizedBox(height: AppSpacing.s05),
          _buildEndereco(controller),
          const SizedBox(height: AppSpacing.s05),
          _buildSexo(context, controller),
          const SizedBox(height: AppSpacing.s05),
          _buildNascimento(controller),
        ],
      ),
    );
  }

  Widget _buildPhoto(EditarcontaController controller) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.heroBg, AppColors.brand60],
                ),
                borderRadius: AppRadius.full,
              ),
              alignment: Alignment.center,
              child: Text(
                controller.iniciais,
                style: Get.textTheme.displayMedium?.copyWith(
                  color: AppColors.textOnColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Positioned(
              right: -2,
              bottom: -2,
              child: GestureDetector(
                onTap: controller.alterarFoto,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.layer01,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.borderSubtle),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(
                    CarbonIcons.camera,
                    size: 15,
                    color: AppColors.brand60,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.s03),
        GestureDetector(
          onTap: controller.alterarFoto,
          child: Text(
            'Alterar foto',
            style: Get.textTheme.bodySmall?.copyWith(
              color: AppColors.brand60,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildField(
    String label,
    TextEditingController fieldController, {
    TextInputType type = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label),
        const SizedBox(height: AppSpacing.s03),
        SizedBox(
          height: 48,
          child: TextField(
            controller: fieldController,
            keyboardType: type,
            style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
            decoration: _inputDecoration(),
          ),
        ),
      ],
    );
  }

  Widget _buildReadonlyField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label),
        const SizedBox(height: AppSpacing.s03),
        Container(
          height: 48,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
          decoration: BoxDecoration(
            color: AppColors.layer02,
            border: Border.all(color: AppColors.borderStrong),
          ),
          child: Text(
            value,
            style: Get.textTheme.bodyMedium?.copyWith(
              fontSize: 15,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSenhaField(EditarcontaController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Senha'),
        const SizedBox(height: AppSpacing.s03),
        GestureDetector(
          onTap: controller.alterarSenha,
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
            decoration: BoxDecoration(
              color: AppColors.layer01,
              border: Border.all(color: AppColors.borderStrong),
            ),
            child: Row(
              children: [
                Text(
                  '••••••••',
                  style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
                ),
                const Spacer(),
                const Icon(
                  CarbonIcons.chevron_right,
                  size: 16,
                  color: AppColors.iconSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEndereco(EditarcontaController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Endereço'),
        const SizedBox(height: AppSpacing.s03),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderStrong),
          ),
          child: Column(
            children: [
              _buildGroupedInput(
                controller.rua_controller,
                'Rua e número',
                showBottomDivider: true,
              ),
              _buildGroupedInput(
                controller.complemento_controller,
                'Complemento (apto, bloco)',
                showBottomDivider: true,
              ),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _buildGroupedInput(
                        controller.cidade_controller,
                        'Cidade',
                        showRightDivider: true,
                      ),
                    ),
                    SizedBox(
                      width: 72,
                      child: _buildGroupedInput(
                        controller.uf_controller,
                        'UF',
                        showRightDivider: true,
                      ),
                    ),
                    SizedBox(
                      width: 110,
                      child: _buildGroupedInput(
                        controller.cep_controller,
                        'CEP',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGroupedInput(
    TextEditingController fieldController,
    String hint, {
    bool showBottomDivider = false,
    bool showRightDivider = false,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border(
          bottom: showBottomDivider
              ? const BorderSide(color: AppColors.borderStrong)
              : BorderSide.none,
          right: showRightDivider
              ? const BorderSide(color: AppColors.borderStrong)
              : BorderSide.none,
        ),
      ),
      child: TextField(
        controller: fieldController,
        style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
        decoration: _inputDecoration(hint: hint, grouped: true),
      ),
    );
  }

  Widget _buildSexo(BuildContext context, EditarcontaController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Sexo'),
        const SizedBox(height: AppSpacing.s03),
        Obx(
          () => Container(
            width: double.infinity,
            color: AppColors.layer02,
            padding: const EdgeInsets.all(AppSpacing.s02),
            child: Row(
              children: [
                Expanded(
                  child: _buildSexoOption(
                    context,
                    label: 'Masculino',
                    selected: controller.sexo.value == 'M',
                    onTap: () => controller.selecionarSexo('M'),
                  ),
                ),
                Expanded(
                  child: _buildSexoOption(
                    context,
                    label: 'Feminino',
                    selected: controller.sexo.value == 'F',
                    onTap: () => controller.selecionarSexo('F'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSexoOption(
    BuildContext context, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: AppColors.transparent,
        highlightColor: AppColors.transparent,
        hoverColor: AppColors.transparent,
      ),
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          constraints: const BoxConstraints(minHeight: 36),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.layer01 : AppColors.transparent,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: AppColors.shadowMedium,
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: Get.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: selected ? AppColors.brand60 : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNascimento(EditarcontaController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel('Data de nascimento'),
        const SizedBox(height: AppSpacing.s03),
        Row(
          children: [
            Expanded(
              child: _buildStandaloneInput(controller.dia_controller, 'Dia'),
            ),
            const SizedBox(width: AppSpacing.s03),
            Expanded(
              child: _buildStandaloneInput(controller.mes_controller, 'Mês'),
            ),
            const SizedBox(width: AppSpacing.s03),
            Expanded(
              flex: 2,
              child: _buildStandaloneInput(controller.ano_controller, 'Ano'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _fieldLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: Get.textTheme.labelSmall?.copyWith(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.4,
      ),
    );
  }

  Widget _buildStandaloneInput(
    TextEditingController fieldController,
    String hint,
  ) {
    return SizedBox(
      height: 48,
      child: TextField(
        controller: fieldController,
        style: Get.textTheme.bodyMedium?.copyWith(fontSize: 15),
        decoration: _inputDecoration(hint: hint),
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint, bool grouped = false}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: Get.textTheme.bodyMedium?.copyWith(
        color: AppColors.textPlaceholder,
      ),
      filled: true,
      fillColor: AppColors.layer01,
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.s04),
      border: grouped
          ? InputBorder.none
          : const OutlineInputBorder(
              borderRadius: AppRadius.none,
              borderSide: BorderSide(color: AppColors.borderStrong),
            ),
      enabledBorder: grouped
          ? InputBorder.none
          : const OutlineInputBorder(
              borderRadius: AppRadius.none,
              borderSide: BorderSide(color: AppColors.borderStrong),
            ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: AppRadius.none,
        borderSide: BorderSide(color: AppColors.focus, width: 2),
      ),
    );
  }
}
