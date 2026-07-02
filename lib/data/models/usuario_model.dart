/// Usuario logado no app (paciente).
class UsuarioModel {
  final String nome;
  final String email;
  final String phone;
  final String sexo;
  final String nascimento;

  const UsuarioModel({
    required this.nome,
    required this.email,
    this.phone = '',
    this.sexo = '',
    this.nascimento = '',
  });

  factory UsuarioModel.fromMap(Map<String, dynamic> map) {
    return UsuarioModel(
      nome: map['nome'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      sexo: map['sexo'] ?? '',
      nascimento: map['nascimento'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'email': email,
      'phone': phone,
      'sexo': sexo,
      'nascimento': nascimento,
    };
  }
}

/// Item do checklist de preparo exibido no detalhe da consulta.
class ChecklistItemModel {
  final String id;
  final String label;
  final String sub;
  final bool done;

  const ChecklistItemModel({
    required this.id,
    required this.label,
    required this.sub,
    this.done = false,
  });

  factory ChecklistItemModel.fromMap(Map<String, dynamic> map) {
    return ChecklistItemModel(
      id: map['id'] ?? '',
      label: map['label'] ?? '',
      sub: map['sub'] ?? '',
      done: map['done'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'label': label, 'sub': sub, 'done': done};
  }
}

/// Texto legal/institucional exibido no Perfil (termos, privacidade, sobre).
class TextoLegalModel {
  final String title;
  final String body;

  const TextoLegalModel({required this.title, required this.body});

  factory TextoLegalModel.fromMap(Map<String, dynamic> map) {
    return TextoLegalModel(title: map['title'] ?? '', body: map['body'] ?? '');
  }

  Map<String, dynamic> toMap() => {'title': title, 'body': body};
}
