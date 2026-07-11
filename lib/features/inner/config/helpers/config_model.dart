/// Usuário logado no app (paciente).
class UsuarioModel {
  final String nome;
  final String email;
  final String telefone;
  final String sexo;
  final String nascimento;

  const UsuarioModel({
    required this.nome,
    required this.email,
    this.telefone = '',
    this.sexo = '',
    this.nascimento = '',
  });

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

/// Texto legal/institucional exibido no Perfil.
class TextoLegalModel {
  final String titulo;
  final String corpo;

  const TextoLegalModel({
    required this.titulo,
    required this.corpo,
  });

  factory TextoLegalModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}
