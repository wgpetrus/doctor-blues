/// Payload de solicitação de consulta enviado pelo paciente.
class AgendamentoModel {
  final String medico_id;
  final String medico_nome;
  final bool presencial;
  final String? local_atendimento;
  final String data;
  final String horario;
  final bool paciente_novo;

  const AgendamentoModel({
    required this.medico_id,
    required this.medico_nome,
    required this.presencial,
    required this.data,
    required this.horario,
    required this.paciente_novo,
    this.local_atendimento,
  });

  factory AgendamentoModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
