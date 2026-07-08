/// Situacao de uma prescricao.
enum PrescricaoStatus { ativa, expirada, suspensa }

/// Prescricao de medicamento exibida na aba Prescricoes.
class PrescricaoModel {
  final String id;
  final String medicamento;
  final PrescricaoStatus status;
  final String dosagem;
  final String frequencia;
  final String? duracao;
  final String? profissional;
  final String? especialidade;
  final String emitida_em;
  final String? expira_em;
  final String? observacoes;

  const PrescricaoModel({
    required this.id,
    required this.medicamento,
    required this.status,
    required this.dosagem,
    required this.frequencia,
    this.duracao,
    this.profissional,
    this.especialidade,
    required this.emitida_em,
    this.expira_em,
    this.observacoes,
  });

  factory PrescricaoModel.fromMap(Map<String, dynamic> map) {
    return PrescricaoModel(
      id: map['id'] ?? '',
      medicamento: map['medicamento'] ?? map['medication'] ?? '',
      status: PrescricaoStatus.values.byName(map['status'] ?? 'ativa'),
      dosagem: map['dosagem'] ?? map['dosage'] ?? '',
      frequencia: map['frequencia'] ?? map['frequency'] ?? '',
      duracao: map['duracao'] ?? map['duration'],
      profissional: map['profissional'] ?? map['professional'],
      especialidade: map['especialidade'] ?? map['specialty'],
      emitida_em: map['emitida_em'] ?? map['issuedAt'] ?? '',
      expira_em: map['expira_em'] ?? map['expiresAt'],
      observacoes: map['observacoes'] ?? map['notes'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'medicamento': medicamento,
      'status': status.name,
      'dosagem': dosagem,
      'frequencia': frequencia,
      'duracao': duracao,
      'profissional': profissional,
      'especialidade': especialidade,
      'emitida_em': emitida_em,
      'expira_em': expira_em,
      'observacoes': observacoes,
    };
  }
}
