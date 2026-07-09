import 'package:get/get.dart';

import 'package:doctorblues/data/mocks/consultas_mock.dart';
import '../../../busca/pesquisar/pesquisar_view.dart';
import 'package:doctorblues/features/core/agenda/consulta/consulta_model.dart';

/// Aba ativa na lista de consultas.
enum ConsultaAba { futuras, completas, canceladas }

/// Tipo de dialogo aberto na lista de consultas.
enum ConsultaDialogo { cancelar, cancelBloqueado, remarcar }

/// Gerencia estado e fluxo da lista de consultas.
class ListaconsultasController extends GetxController {
  final aba_selecionada = ConsultaAba.futuras.obs;
  final completas = <ConsultaModel>[].obs;
  final avaliacao_aberta = false.obs;
  final consulta_avaliacao = Rxn<ConsultaModel>();
  final nota_avaliacao = 0.obs;
  final dialogo_aberto = Rxn<ConsultaDialogo>();
  final consulta_dialogo = Rxn<ConsultaModel>();

  bool get sheetAberto => avaliacao_aberta.value;

  @override
  void onInit() {
    super.onInit();
    // TODO: chamar ConsultasRepository.carregarFuturas/Completas/Canceladas()
    completas.assignAll(consultasCompletasMock);
  }

  void selecionarAba(ConsultaAba aba) => aba_selecionada.value = aba;

  List<ConsultaModel> get listaAtual {
    switch (aba_selecionada.value) {
      case ConsultaAba.futuras:
        return consultasFuturasMock;
      case ConsultaAba.completas:
        return completas;
      case ConsultaAba.canceladas:
        return consultasCanceladasMock;
    }
  }

  void abrirDialogo(ConsultaDialogo tipo, ConsultaModel consulta) {
    dialogo_aberto.value = tipo;
    consulta_dialogo.value = consulta;
  }

  void fecharDialogo() {
    dialogo_aberto.value = null;
    consulta_dialogo.value = null;
  }

  void abrirAvaliacao(ConsultaModel consulta) {
    consulta_avaliacao.value = consulta;
    nota_avaliacao.value = 0;
    avaliacao_aberta.value = true;
  }

  void fecharAvaliacao() {
    avaliacao_aberta.value = false;
    consulta_avaliacao.value = null;
  }

  void definirNota(int nota) => nota_avaliacao.value = nota;

  void enviarAvaliacao(String comentario) {
    // TODO: chamar ConsultasRepository.enviarAvaliacao()
    final consulta = consulta_avaliacao.value;
    if (consulta == null || nota_avaliacao.value == 0) return;

    final index = completas.indexWhere((item) => item.id == consulta.id);
    if (index >= 0) {
      completas[index] = consulta.copyWith(tem_avaliacao: true);
    }
    fecharAvaliacao();
  }

  void confirmarCancelamento() {
    // TODO: chamar ConsultasRepository.cancelarConsulta()
    fecharDialogo();
  }

  void agendarNova() {
    Get.to(() => const PesquisarView());
  }
}
