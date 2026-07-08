import 'package:get/get.dart';

import '../../../../data/mocks/consultas_mock.dart';
import 'prescricao_model.dart';
import 'prescricao_repository.dart';

/// Gerencia estado e fluxo da tela de prescricoes.
class PrescricaoController extends GetxController {
  final prescricao_repository = PrescricaoRepository();
  final is_loading = false.obs;
  final lista = <PrescricaoModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarPrescricoes();
  }

  void carregarPrescricoes() {
    // TODO: chamar prescricao_repository.buscarPrescricoes()
    is_loading.value = true;
    lista.assignAll(prescricoesMock);
    is_loading.value = false;
  }
}
