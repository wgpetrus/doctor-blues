import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supa_carbon_icons/supa_carbon_icons.dart';

import '../../../../../app_theme.dart';
import '../../../../../core/helpers/snackbar_service.dart';
import '../../../../../core/widgets/buttons/dblues_button.dart';
import '../../../../../core/widgets/inputs/dbluestextfield_widget.dart';
import '../../../../../core/widgets/navigation/dblues_appbar.dart';
import 'password_controller.dart';

/// Tela de entrada com senha após informar o e-mail.
class PasswordView extends StatelessWidget {
  const PasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordController());

    if (!controller.is_email_ready) {
      return const Scaffold(
        backgroundColor: AppColors.layer01,
        body: SizedBox.shrink(),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.layer01,
      body: SafeArea(
        child: Column(
          children: [
            DbluesAppBar.marca(
              mostrar_voltar: true,
              on_voltar: controller.goBackToLogin,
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
                      'Entrar com senha',
                      style: Get.textTheme.headlineMedium?.copyWith(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                        letterSpacing: -0.16,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s03),
                    _EmailSubtitle(controller: controller),
                    const SizedBox(height: AppSpacing.s06),
                    Obx(
                      () => DbluesTextField.linhaUnica(
                        controlador: controller.password_controller,
                        focus_node: controller.password_focus,
                        rotulo: 'Senha',
                        sugestao: 'Sua senha',
                        obscure_text: !controller.show_password.value,
                        autofocus: true,
                        autocorrect: false,
                        enable_suggestions: false,
                        text_input_action: TextInputAction.done,
                        onSubmitted: (_) => controller.onSubmit(),
                        suffix_widget: _PasswordToggle(controller: controller),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: controller.password_controller,
                      builder: (context, value, _) => DbluesButton(
                        label: 'Entrar',
                        variant: DbluesButtonVariant.primario,
                        content_alignment: DbluesButtonContentAlignment.entre,
                        icon: CarbonIcons.arrow_right,
                        icon_size: 18,
                        is_disabled: value.text.isEmpty,
                        on_pressed: controller.onSubmit,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.s05),
                    _LegalText(controller: controller),
                    const SizedBox(height: AppSpacing.s06),
                    const Divider(color: AppColors.borderSubtle, height: 1),
                    const SizedBox(height: AppSpacing.s05),
                    _ForgotFooter(controller: controller),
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

class _EmailSubtitle extends StatelessWidget {
  const _EmailSubtitle({required this.controller});

  final PasswordController controller;

  @override
  Widget build(BuildContext context) {
    final base = Get.textTheme.bodyMedium?.copyWith(
      fontSize: 14,
      height: 1.43,
      color: AppColors.textSecondary,
    );
    final chip = base?.copyWith(fontWeight: FontWeight.w500);
    final link = base?.copyWith(
      color: AppColors.brand60,
      fontWeight: FontWeight.w500,
    );

    return Text.rich(
      TextSpan(
        style: base,
        children: [
          const TextSpan(text: 'Seu email não é '),
          TextSpan(text: controller.email, style: chip),
          const TextSpan(text: '? '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: controller.goBackToLogin,
              child: Text('Voltar para o login', style: link),
            ),
          ),
        ],
      ),
    );
  }
}

class _PasswordToggle extends StatelessWidget {
  const _PasswordToggle({required this.controller});

  final PasswordController controller;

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

class _LegalText extends StatelessWidget {
  const _LegalText({required this.controller});

  final PasswordController controller;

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

class _ForgotFooter extends StatelessWidget {
  const _ForgotFooter({required this.controller});

  final PasswordController controller;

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
            const TextSpan(text: 'Não consegue entrar? '),
            WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: GestureDetector(
                onTap: controller.goToForgotPassword,
                child: Text(
                  'Trocar senha',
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
