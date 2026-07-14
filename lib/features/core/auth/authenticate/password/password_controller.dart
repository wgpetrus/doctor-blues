import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app_routes.dart';
import '../../authenticate/login/login_view.dart';
import '../../helpers/auth_repository.dart';
import '../forgotpassword/forgotpassword_view.dart';

/// Gerencia estado e fluxo da tela de senha.
class PasswordController extends GetxController {
  final auth_repository = AuthRepository();

  final password_controller = TextEditingController();
  final password_focus = FocusNode();

  final show_password = false.obs;

  late final String email;
  var _email_ready = false;

  bool get is_email_ready => _email_ready;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is! String || args.trim().isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Get.off(() => const LoginView());
      });
      return;
    }

    email = args.trim();
    _email_ready = true;
  }

  void toggleShowPassword() => show_password.value = !show_password.value;

  void onSubmit() {
    if (password_controller.text.isEmpty) return;

    // TODO: chamar AuthRepository.signInWithEmail(email: email, password: password_controller.text)
    // TODO: tratar erro de credenciais inválidas
    Get.offAllNamed(AppRoutes.home);
  }

  void goBackToLogin() => Get.back();

  void goToForgotPassword() {
    Get.to(
      () => const ForgotpasswordView(),
      arguments: email,
    );
  }

  void openTerms() {
    // TODO: abrir tela/modal de Termos e Condições
  }

  void openPrivacy() {
    // TODO: abrir tela/modal de Política de Privacidade
  }

  @override
  void onClose() {
    password_controller.dispose();
    password_focus.dispose();
    super.onClose();
  }
}
