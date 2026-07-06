import 'package:get/get.dart';

import '../../../../data/mocks/consultas_mock.dart';
import 'prescricao_model.dart';
import 'prescricoes_repository.dart';

/// Gerencia estado e fluxo da tela de prescricoes.
class PrescricoesController extends GetxController {
  final prescricoes_repository = PrescricoesRepository();
  final is_loading = false.obs;
  final lista = <PrescricaoModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    carregarPrescricoes();
  }

  void carregarPrescricoes() {
    // TODO: chamar prescricoes_repository.buscarPrescricoes()
    is_loading.value = true;
    lista.assignAll(prescricoesMock);
    is_loading.value = false;
  }
}
