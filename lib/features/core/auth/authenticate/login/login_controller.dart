import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app_routes.dart';
import '../../../../../core/helpers/validations_helper.dart';
import '../../helpers/auth_repository.dart';
import '../password/password_view.dart';
import '../signup/signup_view.dart';

/// Gerencia estado e fluxo da tela de login.
class LoginController extends GetxController {
  final auth_repository = AuthRepository();

  final email_controller = TextEditingController();
  final email_focus = FocusNode();

  final has_error = false.obs;

  void onSubmit() {
    final email = email_controller.text.trim();
    has_error.value = !ValidationsHelper.isEmail(email);
    if (has_error.value) return;

    Get.to(
      () => const PasswordView(),
      arguments: email,
    );
  }

  void signInWithGoogle() {
    // TODO: chamar AuthRepository.signInWithGoogle()
    // TODO: tratar erro de autenticação social
    Get.offAllNamed(AppRoutes.home);
  }

  void signInWithMicrosoft() {
    // TODO: chamar AuthRepository.signInWithMicrosoft()
    // TODO: tratar erro de autenticação social
    Get.offAllNamed(AppRoutes.home);
  }

  void goToSignup() => Get.to(() => const SignupView());

  void openTerms() {
    // TODO: abrir tela/modal de Termos e Condições
  }

  void openPrivacy() {
    // TODO: abrir tela/modal de Política de Privacidade
  }

  void contactRep() {
    // TODO: abrir mailto:contato@doctorblues.com.br
  }

  @override
  void onClose() {
    email_controller.dispose();
    email_focus.dispose();
    super.onClose();
  }
}
