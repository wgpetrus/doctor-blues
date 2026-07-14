import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../../core/widgets/navigation/dblues_appbar.dart';
import '../../widgets/passwordrules_widget.dart';
import '../../widgets/termscheckbox_widget.dart';
import 'signup_controller.dart';

/// Tela de cadastro de nova conta.
class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());

    return Scaffold(
      backgroundColor: AppColors.layer01,
      body: SafeArea(
        child: Column(
          children: [
            DbluesAppBar.marca(
              mostrar_voltar: true,
              on_voltar: controller.goToLogin,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.s05,
                  AppSpacing.s06,
                  AppSpacing.s05,
                  AppSpacing.s07,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Criar conta',
                      style: Get.textTheme.headlineMedium?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                        letterSpacing: -0.16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s03),
                    Text(
                      'Preencha seus dados para começar a usar o DoctorBlues.',
                      style: Get.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        height: 1.43,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s06),
                    _NameFields(controller: controller),
                    const SizedBox(height: AppSpacing.s05),
                    DbluesTextField.linhaUnica(
                      controlador: controller.email_controller,
                      focus_node: controller.email_focus,
                      rotulo: 'E-mail',
                      sugestao: 'voce@clinica.com',
                      tipo_teclado: TextInputType.emailAddress,
                      text_input_action: TextInputAction.next,
                      onSubmitted: (_) => controller.emailconfirm_focus.requestFocus(),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    DbluesTextField.linhaUnica(
                      controlador: controller.emailconfirm_controller,
                      focus_node: controller.emailconfirm_focus,
                      rotulo: 'Confirmar e-mail',
                      sugestao: 'Digite o e-mail novamente',
                      tipo_teclado: TextInputType.emailAddress,
                      text_input_action: TextInputAction.next,
                      onSubmitted: (_) => controller.password_focus.requestFocus(),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    _PasswordField(controller: controller),
                    const SizedBox(height: AppSpacing.s05),
                    Obx(
                      () => DbluesTermsCheckbox(
                        value: controller.accept_terms.value,
                        on_changed: controller.toggleAcceptTerms,
                        on_terms_tap: controller.openTerms,
                        on_privacy_tap: controller.openPrivacy,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    Obx(
                      () => DbluesButton(
                        label: 'Criar conta',
                        variant: DbluesButtonVariant.primario,
                        content_alignment: DbluesButtonContentAlignment.entre,
                        icon: CarbonIcons.arrow_right,
                        icon_size: 18,
                        is_disabled: !controller.can_submit.value,
                        on_pressed: controller.onSubmit,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s06),
                    const Divider(color: AppColors.borderSubtle, height: 1),
                    const SizedBox(height: AppSpacing.s05),
                    _LoginFooter(controller: controller),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NameFields extends StatelessWidget {
  const _NameFields({required this.controller});

  final SignupController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DbluesCampoRotulo(rotulo: 'Nome e sobrenome'),
        const SizedBox(height: AppSpacing.s02),
        Row(
          children: [
            Expanded(
              child: DbluesTextField.linhaUnica(
                controlador: controller.firstname_controller,
                focus_node: controller.firstname_focus,
                sugestao: 'Nome',
                text_input_action: TextInputAction.next,
                onSubmitted: (_) => controller.lastname_focus.requestFocus(),
              ),
            ),
            const SizedBox(width: AppSpacing.s04),
            Expanded(
              child: DbluesTextField.linhaUnica(
                controlador: controller.lastname_controller,
                focus_node: controller.lastname_focus,
                sugestao: 'Sobrenome',
                text_input_action: TextInputAction.next,
                onSubmitted: (_) => controller.email_focus.requestFocus(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField({required this.controller});

  final SignupController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Obx(
          () => DbluesTextField.linhaUnica(
            controlador: controller.password_controller,
            focus_node: controller.password_focus,
            rotulo: 'Criar senha',
            sugestao: 'Única e difícil de adivinhar',
            obscure_text: !controller.show_password.value,
            autocorrect: false,
            enable_suggestions: false,
            text_input_action: TextInputAction.done,
            onSubmitted: (_) => controller.onSubmit(),
            suffix_widget: _PasswordToggle(controller: controller),
          ),
        ),
        const SizedBox(height: AppSpacing.s04),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller.password_controller,
          builder: (context, value, _) =>
              DbluesPasswordRules(password: value.text),
        ),
      ],
    );
  }
}

class _PasswordToggle extends StatelessWidget {
  const _PasswordToggle({required this.controller});

  final SignupController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GestureDetector(
        onTap: controller.toggleShowPassword,
        behavior: HitTestBehavior.opaque,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(
            controller.show_password.value
                ? CarbonIcons.view_off
                : CarbonIcons.view,
            size: 18,
            color: AppColors.iconSecondary,
          ),
        ),
      ),
    );
  }
}

class _LoginFooter extends StatelessWidget {
  const _LoginFooter({required this.controller});

  final SignupController controller;

  @override
  Widget build(BuildContext context) {
    final base = Get.textTheme.labelSmall?.copyWith(
      fontSize: 12,
      height: 1.33,
      color: AppColors.textSecondary,
    );

    return Center(
      child: Text.rich(
        TextSpan(
          style: base,
          children: [
            const TextSpan(text: 'Já tem uma conta? '),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: GestureDetector(
                onTap: controller.goToLogin,
                child: Text(
                  'Entrar',
                  style: base?.copyWith(
                    color: AppColors.brand60,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
