import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../data/mocks/usuario_mock.dart';
import '../../../config/config_repository.dart';

/// Gerencia estado e fluxo da tela de editar conta.
class EditarcontaController extends GetxController {
  final config_repository = ConfigRepository();

  final nome_controller = TextEditingController(text: usuarioMock.nome);
  final phone_controller = TextEditingController(text: usuarioMock.telefone);
  final rua_controller = TextEditingController();
  final complemento_controller = TextEditingController();
  final cidade_controller = TextEditingController();
  final uf_controller = TextEditingController();
  final cep_controller = TextEditingController();
  final dia_controller = TextEditingController();
  final mes_controller = TextEditingController();
  final ano_controller = TextEditingController();

  final email = usuarioMock.email;
  final sexo = ''.obs;
  final is_salvo = false.obs;

  @override
  void onInit() {
    super.onInit();
    _preencherNascimento();
    sexo.value = usuarioMock.sexo;
  }

  void _preencherNascimento() {
    final partes = usuarioMock.nascimento.split('/');
    if (partes.length == 3) {
      dia_controller.text = partes[0];
      mes_controller.text = partes[1];
      ano_controller.text = partes[2];
    }
  }

  void voltar() => Get.back();

  void selecionarSexo(String valor) => sexo.value = valor;

  void alterarFoto() {
    // TODO: abrir seletor de imagem e enviar para EditarcontaRepository.atualizarFoto()
  }

  void alterarSenha() {
    // TODO: navegar para fluxo de alteracao de senha
  }

  void salvar() {
    // TODO: validar campos
    // TODO: chamar editarconta_repository.salvarConta()
    is_salvo.value = true;
    Future.delayed(const Duration(milliseconds: 600), Get.back);
  }

  String get iniciais {
    final nome = nome_controller.text.trim();
    final partes = nome.split(RegExp(r'\s+'));
    if (partes.length >= 2) {
      return '${partes.first[0]}${partes.last[0]}'.toUpperCase();
    }
    if (nome.isEmpty) return '';
    return nome.substring(0, 1).toUpperCase();
  }

  @override
  void onClose() {
    nome_controller.dispose();
    phone_controller.dispose();
    rua_controller.dispose();
    complemento_controller.dispose();
    cidade_controller.dispose();
    uf_controller.dispose();
    cep_controller.dispose();
    dia_controller.dispose();
    mes_controller.dispose();
    ano_controller.dispose();
    super.onClose();
  }
}
