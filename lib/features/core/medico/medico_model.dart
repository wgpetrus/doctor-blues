/// Card compacto — Home e atalhos.
class MedicoCardModel {
  final String id;
  final String nome;
  final String especialidade;
  final double nota;
  final int total_avaliacoes;
  final String foto;
  final bool telemedicina;

  const MedicoCardModel({
    required this.id,
    required this.nome,
    required this.especialidade,
    required this.nota,
    required this.total_avaliacoes,
    required this.foto,
    this.telemedicina = false,
  });

  factory MedicoCardModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Consultório/endereço de atendimento do médico.
class ConsultorioModel {
  final String label;
  final String endereco;

  const ConsultorioModel({
    required this.label,
    required this.endereco,
  });

  factory ConsultorioModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Convênio aceito pelo médico.
class ConvenioModel {
  final String id;
  final String nome;

  const ConvenioModel({
    required this.id,
    required this.nome,
  });

  factory ConvenioModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Horários agrupados por data — usado no agendamento e no perfil.
class GrupoHorarioModel {
  final String data;
  final List<String> horarios;

  const GrupoHorarioModel({
    required this.data,
    required this.horarios,
  });

  factory GrupoHorarioModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Avaliação recebida pelo médico (exibição na tela de detalhes).
class ReviewMedicoModel {
  final String autor;
  final String data;
  final double nota;
  final String comentario;
  final bool verificada;

  const ReviewMedicoModel({
    required this.autor,
    required this.data,
    required this.nota,
    required this.comentario,
    required this.verificada,
  });

  factory ReviewMedicoModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Perfil completo para tela de detalhes e agendamento.
class MedicoModel {
  final String id;
  final String bio;
  final bool aceita_novos;
  final double nota_espera;
  final double nota_atendimento;
  final List<ConsultorioModel> consultorios;
  final List<ConvenioModel> convenios;
  final int percentual_convenio;
  final List<String> formacao;
  final List<String> nomes_clinica;
  final List<String> afiliacoes;
  final List<String> certificacoes;
  final List<String> idiomas;
  final int total_fotos;
  final List<GrupoHorarioModel> horarios;
  final List<ReviewMedicoModel> avaliacoes;

  const MedicoModel({
    required this.id,
    required this.bio,
    required this.aceita_novos,
    required this.nota_espera,
    required this.nota_atendimento,
    required this.consultorios,
    required this.convenios,
    required this.percentual_convenio,
    required this.formacao,
    required this.nomes_clinica,
    required this.afiliacoes,
    required this.certificacoes,
    required this.idiomas,
    required this.total_fotos,
    required this.horarios,
    required this.avaliacoes,
  });

  factory MedicoModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
