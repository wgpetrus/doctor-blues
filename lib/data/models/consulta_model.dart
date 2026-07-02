/// Situacao de uma consulta na agenda do paciente.
enum ConsultaStatus { aguardando, concluida, cancelada }

/// Modalidade do atendimento.
enum ConsultaKind { online, presencial }

/// Consulta do paciente (aba Consultas).
class ConsultaModel {
  final String id;
  final String doctor;
  final String service;
  final ConsultaKind kind;
  final String start;
  final ConsultaStatus status;
  final String? photo;
  final bool hasReview;

  const ConsultaModel({
    required this.id,
    required this.doctor,
    required this.service,
    required this.kind,
    required this.start,
    required this.status,
    this.photo,
    this.hasReview = false,
  });

  factory ConsultaModel.fromMap(Map<String, dynamic> map) {
    return ConsultaModel(
      id: map['id'] ?? '',
      doctor: map['doctor'] ?? '',
      service: map['service'] ?? '',
      kind: ConsultaKind.values.byName(map['kind'] ?? 'presencial'),
      start: map['start'] ?? '',
      status: ConsultaStatus.values.byName(map['status'] ?? 'aguardando'),
      photo: map['photo'],
      hasReview: map['hasReview'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'doctor': doctor,
      'service': service,
      'kind': kind.name,
      'start': start,
      'status': status.name,
      'photo': photo,
      'hasReview': hasReview,
    };
  }
}
