import 'package:get/get.dart';
import '../busca/localizacao/localizacao_view.dart';
import '../busca/pesquisar/pesquisar_view.dart';
import '../medicos/detalhesmedico/detalhesmedico_view.dart';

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
    Get.to(() => const PesquisarView());
  }

  void verResultados() {
    // TODO: passar modo_index, quando_id e convenio_id para o fluxo de busca
    Get.to(() => const PesquisarView());
  }

  void abrirEspecialidade(String label) {
    // TODO: passar especialidade e filtros ativos para LocalizacaoController
    Get.to(() => const LocalizacaoView());
  }

  void verTodasEspecialidades() {
    Get.to(() => const PesquisarView());
  }

  void abrirProfissional(String id) {
    Get.to(() => DetalhesmedicoView(medico_id: id));
  }
}
