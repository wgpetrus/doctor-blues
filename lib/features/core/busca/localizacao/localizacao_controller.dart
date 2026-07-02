import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/mocks/busca_mock.dart';
import '../resultados/resultados_view.dart';

/// Controlador da tela de localizacao.
class LocalizacaoController extends GetxController {
  final query_controller = TextEditingController();
  final especialidade = ''.obs;
  final query = ''.obs;
  final localizacao = ''.obs;
  final sugestoes = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: receber especialidade selecionada da navegacao (Get.arguments)
    // TODO: carregar sugestoes via BuscaRepository.listarSugestoesLocalizacao('')
    sugestoes.value = sugestoesLocalizacaoMock;
  }

  void atualizarQuery(String value) {
    query.value = value;
    // TODO: filtrar sugestoes via BuscaRepository.listarSugestoesLocalizacao(value)
  }

  void limparQuery() {
    query_controller.clear();
    query.value = '';
  }

  List<String> get sugestoesFiltradas {
    final q = query.value.trim().toLowerCase();
    if (q.isEmpty) return sugestoes;
    return sugestoes.where((s) => s.toLowerCase().contains(q)).toList();
  }

  void selecionarLocalizacao(String value) {
    localizacao.value = value;
    // TODO: passar especialidade e localizacao para ResultadosController
    Get.to(() => const ResultadosView());
  }

  void voltar() {
    Get.back();
  }

  @override
  void onClose() {
    query_controller.dispose();
    super.onClose();
  }
}
