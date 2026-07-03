/// Tipo de atendimento da consulta.
enum ConsultaTipo { online, presencial }

/// Status da consulta.
enum ConsultaStatus { aguardando, concluida, cancelada }

/// Entidade de dados de uma consulta do paciente.
class ConsultaModel {
  final String id;
  final String nome_medico;
  final String servico;
  final ConsultaTipo tipo;
  final String inicio;
  final ConsultaStatus status;
  final String? foto;
  final bool tem_avaliacao;

  const ConsultaModel({
    required this.id,
    required this.nome_medico,
    required this.servico,
    required this.tipo,
    required this.inicio,
    required this.status,
    this.foto,
    this.tem_avaliacao = false,
  });

  ConsultaModel copyWith({bool? tem_avaliacao}) {
    return ConsultaModel(
      id: id,
      nome_medico: nome_medico,
      servico: servico,
      tipo: tipo,
      inicio: inicio,
      status: status,
      foto: foto,
      tem_avaliacao: tem_avaliacao ?? this.tem_avaliacao,
    );
  }

  factory ConsultaModel.fromMap(Map<String, dynamic> map) {
    return ConsultaModel(
      id: map['id'] ?? '',
      nome_medico: map['nome_medico'] ?? map['doctor'] ?? '',
      servico: map['servico'] ?? map['service'] ?? '',
      tipo: ConsultaTipo.values.byName(map['tipo'] ?? map['kind'] ?? 'presencial'),
      inicio: map['inicio'] ?? map['start'] ?? '',
      status: ConsultaStatus.values.byName(map['status'] ?? 'aguardando'),
      foto: map['foto'] ?? map['photo'],
      tem_avaliacao: map['tem_avaliacao'] ?? map['hasReview'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome_medico': nome_medico,
      'servico': servico,
      'tipo': tipo.name,
      'inicio': inicio,
      'status': status.name,
      'foto': foto,
      'tem_avaliacao': tem_avaliacao,
    };
  }
}
