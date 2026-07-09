/// Tipo de atendimento da consulta.
enum ConsultaTipo {
  presencial,
  online,
}

/// Status da consulta.
enum ConsultaStatus {
  aguardando,
  concluida,
  cancelada,
}

/// Entidade principal da jornada do paciente.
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
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Payload de avaliação enviada pelo paciente após consulta concluída.
class AvaliacaoConsultaModel {
  final String consulta_id;
  final int nota;
  final String comentario;

  const AvaliacaoConsultaModel({
    required this.consulta_id,
    required this.nota,
    required this.comentario,
  });

  factory AvaliacaoConsultaModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
