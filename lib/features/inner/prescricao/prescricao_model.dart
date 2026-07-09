/// Situação de uma prescrição.
enum PrescricaoStatus {
  ativa,
  expirada,
  suspensa,
}

/// Prescrição de medicamento exibida na aba Prescrições.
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
  final String? observacao;

  const PrescricaoModel({
    required this.id,
    required this.medicamento,
    required this.status,
    required this.dosagem,
    required this.frequencia,
    required this.emitida_em,
    this.duracao,
    this.profissional,
    this.especialidade,
    this.expira_em,
    this.observacao,
  });

  factory PrescricaoModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
