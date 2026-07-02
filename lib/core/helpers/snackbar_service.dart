import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../app_theme.dart';

/// Feedback transitório ao usuário — único ponto autorizado para [Fluttertoast].
abstract final class SnackbarService {
  static void sucesso(String mensagem) {
    _exibir(mensagem, AppColors.success, AppColors.textOnColor);
  }

  static void erro(String mensagem) {
    _exibir(mensagem, AppColors.danger, AppColors.textOnColor);
  }

  static void aviso(String mensagem) {
    _exibir(mensagem, AppColors.textPrimary, AppColors.textOnColor);
  }

  static void info(String mensagem) {
    _exibir(mensagem, AppColors.info, AppColors.textOnColor);
  }

  static void emDesenvolvimento() {
    info('Funcionalidade em desenvolvimento');
  }

  static void _exibir(String mensagem, Color fundo, Color texto) {
    Fluttertoast.showToast(
      msg: mensagem,
      gravity: ToastGravity.BOTTOM,
      toastLength: Toast.LENGTH_SHORT,
      backgroundColor: fundo,
      textColor: texto,
      fontSize: 14,
    );
  }
}
