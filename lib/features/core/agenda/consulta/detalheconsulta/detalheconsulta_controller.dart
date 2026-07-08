import 'package:get/get.dart';

import 'package:doctorblues/data/mocks/consultas_mock.dart';
import '../../agenda_model.dart';

/// Gerencia estado e fluxo do detalhe da consulta.
class DetalheconsultaController extends GetxController {
  DetalheconsultaController({required this.consulta_id});

  final String consulta_id;

  final consulta = Rxn<ConsultaModel>();
  final guia_expandida = false.obs;
  final alterar_aberto = false.obs;

  @override
  void onInit() {
    super.onInit();
    carregarConsulta();
  }

  void carregarConsulta() {
    // TODO: chamar ConsultasRepository.carregarPorId(consulta_id)
    final todas = [
      ...consultasFuturasMock,
      ...consultasCompletasMock,
      ...consultasCanceladasMock,
    ];

    for (final item in todas) {
      if (item.id == consulta_id) {
        consulta.value = item;
        return;
      }
    }

    voltar();
  }

  bool get is_futura => consulta.value?.status == ConsultaStatus.aguardando;

  void voltar() => Get.back();

  void alternarAlterar() => alterar_aberto.toggle();

  void fecharAlterar() => alterar_aberto.value = false;

  void expandirGuia() => guia_expandida.value = true;

  void buscarOutroHorario() {
    // TODO: navegar para fluxo de busca com contexto da consulta
    fecharAlterar();
  }

  void cancelarConsulta() {
    // TODO: chamar ConsultasRepository.cancelarConsulta()
    fecharAlterar();
  }
}
