import '../../../data/models/consulta_model.dart';
import 'agendamentopaciente_model.dart';

/// Integrações de backend do fluxo de agendamento do paciente.
class AgendamentoRepository {
  Future<ConsultaModel?> agendarConsulta(
    AgendamentopacienteModel solicitacao,
  ) async {
    // TODO: integrar com endpoint POST /consultas
    // TODO: mapear resposta para ConsultaModel
    throw UnimplementedError();
  }

  Future<bool> validarHorario({
    required String medico_id,
    required String data,
    required String horario,
    required bool presencial,
    String? local,
  }) async {
    // TODO: integrar com endpoint GET /medicos/:id/slots/validar
    // TODO: retornar false se o slot não estiver mais disponível
    throw UnimplementedError();
  }
}
