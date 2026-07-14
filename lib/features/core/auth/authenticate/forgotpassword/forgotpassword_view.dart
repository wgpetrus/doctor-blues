import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../../core/widgets/navigation/dblues_appbar.dart';
import 'forgotpassword_controller.dart';

/// Tela para solicitar link de criação de nova senha.
class ForgotpasswordView extends StatelessWidget {
  const ForgotpasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotpasswordController());

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            DbluesAppBar.padrao(
              titulo: 'Criar nova senha',
              on_voltar: () {
                if (controller.is_sent.value) {
                  controller.goToLogin();
                } else {
                  controller.goBack();
                }
              },
            ),
            Expanded(
              child: Obx(
                () => controller.is_sent.value
                    ? _SuccessContent(controller: controller)
                    : _FormWithSave(controller: controller),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Formulário + faixa de envio (`.pf-form` + `.pf-save` da referência web).
class _FormWithSave extends StatelessWidget {
  const _FormWithSave({required this.controller});

  final ForgotpasswordController controller;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.s05, AppSpacing.s06, AppSpacing.s05, AppSpacing.s05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Enviaremos um e-mail com um link para você criar uma nova senha.',
                  style: Get.textTheme.bodyMedium?.copyWith(
                    fontSize: 14,
                    height: 1.43,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.s06),
                Obx(
                  () => DbluesTextField.linhaUnica(
                    controlador: controller.email_controller,
                    focus_node: controller.email_focus,
                    rotulo: 'E-mail',
                    rotulo_uppercase: true,
                    sugestao: 'voce@email.com',
                    estilo: DbluesTextFieldStyle.contorno,
                    cor_fundo: AppColors.layer01,
                    tipo_teclado: TextInputType.emailAddress,
                    text_input_action: TextInputAction.done,
                    onSubmitted: (_) => controller.onSubmit(),
                    esta_invalido: controller.has_error.value,
                    mensagem_erro: controller.has_error.value
                        ? 'Informe um e-mail válido.'
                        : null,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.s05),
            decoration: const BoxDecoration(
              color: AppColors.layer01,
              border: Border(
                top: BorderSide(color: AppColors.borderSubtle),
              ),
            ),
            child: ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller.email_controller,
              builder: (context, value, _) => DbluesButton(
                label: 'Enviar',
                variant: DbluesButtonVariant.primario,
                is_disabled: value.text.trim().isEmpty,
                on_pressed: controller.onSubmit,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuccessContent extends StatelessWidget {
  const _SuccessContent({required this.controller});

  final ForgotpasswordController controller;

  @override
  Widget build(BuildContext context) {
    final email = controller.email_controller.text.trim();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.s05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(
            CarbonIcons.checkmark,
            size: 32,
            color: AppColors.textPrimary,
          ),
          const SizedBox(height: AppSpacing.s05),
          Text(
            'Verifique seu e-mail',
            style: Get.textTheme.headlineMedium?.copyWith(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: AppSpacing.s04),
          Text.rich(
            TextSpan(
              style: Get.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                height: 1.43,
                color: AppColors.textSecondary,
              ),
              children: [
                const TextSpan(
                  text: 'Acabamos de enviar um e-mail para ',
                ),
                TextSpan(
                  text: email,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const TextSpan(
                  text: ' com o link para criar uma nova senha.',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s06),
          Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 280),
              child: DbluesButton(
                label: 'Voltar para o login',
                variant: DbluesButtonVariant.primario,
                on_pressed: controller.goToLogin,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
