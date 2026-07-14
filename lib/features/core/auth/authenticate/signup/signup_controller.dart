import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/helpers/snackbar_service.dart';
import '../../../../../core/helpers/validations_helper.dart';
import '../../helpers/auth_repository.dart';
import '../../widgets/passwordrules_widget.dart';

/// Gerencia estado e fluxo da tela de criar conta.
class SignupController extends GetxController {
  final auth_repository = AuthRepository();

  final firstname_controller = TextEditingController();
  final lastname_controller = TextEditingController();
  final email_controller = TextEditingController();
  final emailconfirm_controller = TextEditingController();
  final password_controller = TextEditingController();
  final firstname_focus = FocusNode();
  final lastname_focus = FocusNode();
  final email_focus = FocusNode();
  final emailconfirm_focus = FocusNode();
  final password_focus = FocusNode();

  final show_password = false.obs;
  final accept_terms = false.obs;
  final can_submit = false.obs;

  @override
  void onInit() {
    super.onInit();
    for (final controller in _form_controllers) {
      controller.addListener(_updateCanSubmit);
    }
  }

  List<TextEditingController> get _form_controllers => [
    firstname_controller,
    lastname_controller,
    email_controller,
    emailconfirm_controller,
    password_controller,
  ];

  void toggleShowPassword() => show_password.value = !show_password.value;

  void toggleAcceptTerms() {
    accept_terms.value = !accept_terms.value;
    _updateCanSubmit();
  }

  void _updateCanSubmit() {
    can_submit.value =
        firstname_controller.text.trim().isNotEmpty &&
        lastname_controller.text.trim().isNotEmpty &&
        ValidationsHelper.isEmail(email_controller.text) &&
        email_controller.text.trim() == emailconfirm_controller.text.trim() &&
        DbluesPasswordRules.meetsAll(password_controller.text) &&
        accept_terms.value;
  }

  void onSubmit() {
    if (!can_submit.value) return;

    // TODO: validar campos do formulário de cadastro
    // TODO: chamar AuthRepository.signUp com first_name, last_name, email e password
    // TODO: tratar erro de cadastro (e-mail já existente, etc.)
    // TODO: navegar para home após cadastro bem-sucedido
    SnackbarService.emDesenvolvimento();
  }

  void openTerms() {
    // TODO: abrir tela/modal de Termos de uso
    SnackbarService.emDesenvolvimento();
  }

  void openPrivacy() {
    // TODO: abrir tela/modal de Política de privacidade
    SnackbarService.emDesenvolvimento();
  }

  void goToLogin() => Get.back();

  @override
  void onClose() {
    for (final controller in _form_controllers) {
      controller.removeListener(_updateCanSubmit);
      controller.dispose();
    }
    password_focus.dispose();
    firstname_focus.dispose();
    lastname_focus.dispose();
    email_focus.dispose();
    emailconfirm_focus.dispose();
    super.onClose();
  }
}
