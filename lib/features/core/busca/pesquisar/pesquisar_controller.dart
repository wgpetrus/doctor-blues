import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/mocks/busca_mock.dart';
import '../../../../data/models/busca_model.dart';
import '../localizacao/localizacao_view.dart';

/// Controlador da tela de busca de especialidades.
class PesquisarController extends GetxController {
  final query_controller = TextEditingController();
  final query = ''.obs;
  final _all = <EspecialidadeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: carregar especialidades via BuscaRepository.listarEspecialidadesPopulares()
    // TODO: carregar especialidades via BuscaRepository.listarTodasEspecialidades()
    _all.value = [...especialidadesPopularesMock, ...todasEspecialidadesMock];
  }

  void atualizarQuery(String value) {
    query.value = value;
    // TODO: delegar filtro para BuscaRepository.buscarEspecialidades(value)
  }

  void limparQuery() {
    query_controller.clear();
    query.value = '';
  }

  List<EspecialidadeModel> get resultadosFiltrados {
    final q = query.value.toLowerCase().trim();
    if (q.isEmpty) return [];
    return _all.where((item) => item.label.toLowerCase().contains(q)).toList();
  }

  void cancelar() {
    Get.back();
  }

  void selecionarEspecialidade(String label) {
    // TODO: passar especialidade selecionada para LocalizacaoController
    Get.to(() => const LocalizacaoView());
  }

  @override
  void onClose() {
    query_controller.dispose();
    super.onClose();
  }
}
