import '../agendamento/agendamento_model.dart';
import '../consulta/consulta_model.dart';

/// Repository de consultas do paciente.
class AgendaRepository {
  /// Carrega todas as consultas futuras do paciente.
  Future<List<dynamic>> carregarFuturas() async {
    // TODO: integrar com endpoint GET /consultas?futuras
    return [];
  }

  /// Carrega todas as consultas concluidas do paciente.
  Future<List<dynamic>> carregarCompletas() async {
    // TODO: integrar com endpoint GET /consultas?completas
    return [];
  }

  /// Carrega todas as consultas canceladas do paciente.
  Future<List<dynamic>> carregarCanceladas() async {
    // TODO: integrar com endpoint GET /consultas?canceladas
    return [];
  }

  /// Carrega uma consulta pelo id.
  Future<dynamic> carregarPorId(String id) async {
    // TODO: integrar com endpoint GET /consultas/:id
    return null;
  }

  /// Cancela uma consulta pelo id.
  Future<void> cancelarConsulta(String id) async {
    // TODO: integrar com endpoint POST /consultas/:id/cancelar
  }

  /// Remarca uma consulta.
  Future<void> remarcarConsulta(String id, String novoHorario) async {
    // TODO: integrar com endpoint POST /consultas/:id/remarcar
  }

  /// Envia avaliação de atendimento.
  Future<void> enviarAvaliacao(String id, int nota, String? comentario) async {
    // TODO: integrar com endpoint POST /consultas/:id/avaliacao
  }

  /// Agenda uma nova consulta.
  Future<ConsultaModel?> agendarConsulta(
    AgendamentoModel solicitacao,
  ) async {
    // TODO: integrar com endpoint POST /consultas
    // TODO: mapear resposta para ConsultaModel
    throw UnimplementedError();
  }

  /// Valida se um horario está disponivel.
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
