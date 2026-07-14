import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/helpers/snackbar_service.dart';
import '../../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../../core/widgets/navigation/dblues_appbar.dart';
import '../../widgets/authdivider_widget.dart';
import '../../widgets/socialbutton_widget.dart';
import 'login_controller.dart';

/// Tela de login — entrada do fluxo de autenticação.
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: AppColors.layer01,
      body: SafeArea(
        child: Column(
          children: [
            DbluesAppBar.marca(),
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
                      'Bem-vindo de volta!',
                      style: Get.textTheme.headlineMedium?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                        letterSpacing: -0.16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s03),
                    _Subtitle(controller: controller),
                    const SizedBox(height: AppSpacing.s06),
                    DbluesSocialButton(
                      provider: SocialProvider.google,
                      on_pressed: controller.signInWithGoogle,
                    ),
                    const SizedBox(height: AppSpacing.s04),
                    DbluesSocialButton(
                      provider: SocialProvider.microsoft,
                      on_pressed: controller.signInWithMicrosoft,
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    const DbluesAuthDivider(),
                    const SizedBox(height: AppSpacing.s05),
                    Obx(
                      () => DbluesTextField.linhaUnica(
                        controlador: controller.email_controller,
                        focus_node: controller.email_focus,
                        rotulo: 'E-mail',
                        sugestao: 'voce@clinica.com',
                        tipo_teclado: TextInputType.emailAddress,
                        text_input_action: TextInputAction.done,
                        onSubmitted: (_) => controller.onSubmit(),
                        esta_invalido: controller.has_error.value,
                        mensagem_erro: controller.has_error.value
                            ? 'Informe um e-mail válido.'
                            : null,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: controller.email_controller,
                      builder: (context, value, _) => DbluesButton(
                        label: 'Continuar com e-mail',
                        variant: DbluesButtonVariant.primario,
                        content_alignment: DbluesButtonContentAlignment.entre,
                        icon: CarbonIcons.arrow_right,
                        icon_size: 18,
                        is_disabled: value.text.trim().isEmpty,
                        on_pressed: controller.onSubmit,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    _LegalText(controller: controller),
                    const SizedBox(height: AppSpacing.s06),
                    const Divider(color: AppColors.borderSubtle, height: 1),
                    const SizedBox(height: AppSpacing.s05),
                    _SignupFooter(controller: controller),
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

class _Subtitle extends StatelessWidget {
  const _Subtitle({required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: Get.textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          height: 1.43,
          color: AppColors.textSecondary,
        ),
        children: [
          const TextSpan(text: 'Tem uma clínica e quer usar o DoctorBlues? '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () {
                controller.contactRep();
                SnackbarService.emDesenvolvimento();
              },
              child: Text(
                'Fale diretamente com nosso representante.',
                style: Get.textTheme.bodyMedium?.copyWith(
                  fontSize: 14,
                  height: 1.43,
                  color: AppColors.brand60,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LegalText extends StatelessWidget {
  const _LegalText({required this.controller});

  final LoginController controller;

  @override
  Widget build(BuildContext context) {
    final base = Get.textTheme.labelSmall?.copyWith(
      fontSize: 12,
      height: 1.33,
      color: AppColors.textSecondary,
    );
    final link = base?.copyWith(
      color: AppColors.brand60,
      fontWeight: FontWeight.w500,
    );

    return Center(
      child: Text.rich(
      TextSpan(
        style: base,
        children: [
          const TextSpan(text: 'Ao entrar, você aceita os '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () {
                controller.openTerms();
                SnackbarService.emDesenvolvimento();
              },
              child: Text('Termos e Condições', style: link),
            ),
          ),
          const TextSpan(text: ' e nossa '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () {
                controller.openPrivacy();
                SnackbarService.emDesenvolvimento();
              },
              child: Text('Política de Privacidade', style: link),
            ),
          ),
          const TextSpan(text: '.'),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class _SignupFooter extends StatelessWidget {
  const _SignupFooter({required this.controller});

  final LoginController controller;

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
            const TextSpan(text: 'Não possui uma conta? '),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: GestureDetector(
                onTap: controller.goToSignup,
                child: Text(
                  'Cadastrar-se',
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
