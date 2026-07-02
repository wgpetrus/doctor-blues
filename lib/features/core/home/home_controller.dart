import 'package:get/get.dart';

/// Gerencia estado e fluxo da tela Home (Explorar).
class HomeController extends GetxController {
  final modo_index = 0.obs;
  final filter_open = false.obs;
  final quando_id = 'any'.obs;
  final convenio_id = 'any'.obs;

  void alternarModo(int index) {
    modo_index.value = index;
    // TODO: propagar modo selecionado (local/online) para o fluxo de busca
  }

  void alternarFiltro() {
    filter_open.value = !filter_open.value;
  }

  void selecionarQuando(String id) {
    quando_id.value = id;
    // TODO: aplicar filtro de disponibilidade na busca de profissionais
  }

  void selecionarConvenio(String id) {
    convenio_id.value = id;
    // TODO: aplicar filtro de convênio na busca de profissionais
  }

  void limparFiltros() {
    quando_id.value = 'any';
    convenio_id.value = 'any';
    // TODO: resetar filtros persistidos e atualizar resultados da busca
  }

  void abrirBusca() {
    // TODO: navegar para tela Pesquisar (Get.to)
  }

  void verResultados() {
    // TODO: navegar para Pesquisar/Resultados com modo e filtros ativos
  }

  void abrirEspecialidade(String label) {
    // TODO: navegar para Localização passando a especialidade selecionada
  }

  void verTodasEspecialidades() {
    // TODO: navegar para tela Pesquisar
  }

  void abrirProfissional(String id) {
    // TODO: navegar para Detalhes do médico (Get.to)
  }
}
