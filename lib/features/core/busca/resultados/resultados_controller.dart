import 'package:get/get.dart';
import '../../medico/detalhesmedico/detalhesmedico_view.dart';
import '../../../../data/mocks/busca_mock.dart';
import 'package:doctorblues/features/core/busca/helpers/busca_model.dart';

/// Controlador da tela de resultados da busca.
class ResultadosController extends GetxController {
  final especialidade = ''.obs;
  final localizacao = ''.obs;
  final modo = 'local'.obs;
  final quando_id = 'any'.obs;
  final convenio_id = 'any'.obs;
  final provedores = <ResultadoBuscaModel>[].obs;
  final total = 0.obs;
  final is_loading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // TODO: receber especialidade, localizacao, modo, quando_id e convenio_id da navegacao
    carregarProvedores();
  }

  void alternarModo(String value) {
    modo.value = value;
    // TODO: recarregar resultados com novo modo
  }

  void selecionarQuando(String id) {
    quando_id.value = id;
    // TODO: recarregar resultados com novo filtro de disponibilidade
  }

  void selecionarConvenio(String id) {
    convenio_id.value = id;
    // TODO: recarregar resultados com novo filtro de convenio
  }

  Future<void> carregarProvedores() async {
    is_loading.value = true;
    // TODO: chamar BuscaRepository.buscarProvedores()
    // TODO: chamar BuscaRepository.obterContagemResultados()
    provedores.value = provedoresBuscaMock;
    total.value = resultCountMock;
    is_loading.value = false;
  }

  void editarBusca() {
    // TODO: navegar para PesquisarView com contexto da busca atual
  }

  void abrirFiltros() {
    // TODO: abrir painel de filtros (disponibilidade, convenio, modo)
  }

  void abrirProfissional(String id) {
    Get.to(() => DetalhesmedicoView(medico_id: id));
  }

  void voltar() {
    Get.back();
  }
}
