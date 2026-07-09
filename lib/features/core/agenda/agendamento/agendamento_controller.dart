import 'package:get/get.dart';

import '../../../../app_routes.dart';
import '../../../../core/widgets/navigation/dblues_bottomnav.dart';

import '../consulta/consulta_model.dart';
import '../helpers/agenda_repository.dart';
import 'agendamento_model.dart';

/// Gerencia o fluxo de agendamento (confirmar horário e consulta agendada).
class AgendamentoController extends GetxController {
  AgendamentoController({
    required this.medico_id,
    required this.medico_nome,
  });

  // ignore: unused_field
  final _repository = AgendaRepository();

  final String medico_id;
  final String medico_nome;

  final slot_data = RxnString();
  final slot_hora = RxnString();
  final tipo_index = 0.obs;
  final local_index = 0.obs;
  final local_endereco = RxnString();
  final is_novo = true.obs;
  final agendado = false.obs;
  final is_loading = false.obs;
  final consulta = Rxn<ConsultaModel>();

  bool get slot_aberto => slot_data.value != null && slot_hora.value != null;

  bool get presencial => tipo_index.value == 0;

  void selecionarHorario(String data, String hora) {
    slot_data.value = data;
    slot_hora.value = hora;
  }

  void cancelarHorario() {
    slot_data.value = null;
    slot_hora.value = null;
  }

  void alternarNovo(bool value) {
    is_novo.value = value;
  }

  void selecionarTipo(int index) {
    tipo_index.value = index;
  }

  void selecionarLocal(int index, String endereco) {
    local_index.value = index;
    local_endereco.value = endereco;
  }

  AgendamentoModel? montarSolicitacao() {
    if (!slot_aberto) return null;

    return AgendamentoModel(
      medico_id: medico_id,
      medico_nome: medico_nome,
      presencial: presencial,
      local_atendimento: presencial ? local_endereco.value : null,
      data: slot_data.value!,
      horario: slot_hora.value!,
      paciente_novo: is_novo.value,
    );
  }

  Future<void> confirmarHorario() async {
    // TODO: integrar validação e chamada ao AgendaRepository.agendarConsulta()
    agendado.value = true;
    cancelarHorario();
  }

  void fecharAgendado() {
    agendado.value = false;
  }

  void verAgenda() {
    Get.offAllNamed(
      AppRoutes.home,
      arguments: {'tab': BottomNavTab.consultas},
    );
  }

  @override
  void onClose() {
    super.onClose();
  }
}
