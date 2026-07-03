/// Dados da solicitação de agendamento feita pelo paciente.
class AgendamentopacienteModel {
  final String medico_id;
  final String medico_nome;
  final bool presencial;
  final String? local;
  final String data;
  final String horario;
  final bool paciente_novo;

  const AgendamentopacienteModel({
    required this.medico_id,
    required this.medico_nome,
    required this.presencial,
    required this.data,
    required this.horario,
    required this.paciente_novo,
    this.local,
  });

  factory AgendamentopacienteModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar fromMap conforme contrato POST /consultas
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar toMap conforme contrato POST /consultas
    throw UnimplementedError();
  }
}
