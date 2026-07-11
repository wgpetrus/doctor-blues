/// Opção selecionável (filtros, listas de busca).
class EspecialidadeModel {
  final String id;
  final String label;

  const EspecialidadeModel({
    required this.id,
    required this.label,
  });

  factory EspecialidadeModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Tile do Home com imagem.
class EspecialidadeDestaqueModel {
  final String label;
  final String asset;

  const EspecialidadeDestaqueModel({
    required this.label,
    required this.asset,
  });

  factory EspecialidadeDestaqueModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Resumo de vagas por dia no card de resultado.
class DisponibilidadeDiaModel {
  final String label;
  final int total;

  const DisponibilidadeDiaModel({
    required this.label,
    required this.total,
  });

  factory DisponibilidadeDiaModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Profissional retornado na listagem de resultados (contexto de busca).
class ResultadoBuscaModel {
  final String id;
  final String nome;
  final String especialidade;
  final String endereco;
  final double distancia_km;
  final double nota;
  final int total_avaliacoes;
  final bool patrocinado;
  final bool telemedicina;
  final List<String> destaques;
  final String foto;
  final List<DisponibilidadeDiaModel> disponibilidade;

  const ResultadoBuscaModel({
    required this.id,
    required this.nome,
    required this.especialidade,
    required this.endereco,
    required this.distancia_km,
    required this.nota,
    required this.total_avaliacoes,
    required this.foto,
    this.patrocinado = false,
    this.telemedicina = false,
    this.destaques = const [],
    this.disponibilidade = const [],
  });

  factory ResultadoBuscaModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
