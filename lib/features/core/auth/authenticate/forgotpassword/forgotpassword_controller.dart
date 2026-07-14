import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../app_routes.dart';
import '../../../../../core/helpers/validations_helper.dart';
import '../../helpers/auth_repository.dart';

/// Gerencia estado e fluxo da tela de trocar senha.
class ForgotpasswordController extends GetxController {
  final auth_repository = AuthRepository();

  final email_controller = TextEditingController();
  final email_focus = FocusNode();

  final has_error = false.obs;
  final is_sent = false.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is String && args.trim().isNotEmpty) {
      email_controller.text = args.trim();
    }
  }

  void onSubmit() {
    final email = email_controller.text.trim();
    has_error.value = !ValidationsHelper.isEmail(email);
    if (has_error.value) return;

    // TODO: chamar AuthRepository.resetPassword(email: email)
    // TODO: tratar erro de envio
    is_sent.value = true;
  }

  void goBack() => Get.back();

  void goToLogin() => Get.offAllNamed(AppRoutes.auth);

  @override
  void onClose() {
    email_controller.dispose();
    email_focus.dispose();
    super.onClose();
  }
}
