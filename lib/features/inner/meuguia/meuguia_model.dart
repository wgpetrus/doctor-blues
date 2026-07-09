/// Natureza do item do guia (usada para o ícone).
enum MeuguiaKind {
  med,
  activity,
  measure,
  habito,
}

/// Tipo escolhido pelo usuário ao adicionar um item ao guia.
enum MeuguiaTipo {
  atividade,
  medida,
  habito,
}

/// Item da rotina/medicação exibido em "Meu Guia".
class MeuguiaItemModel {
  final String id;
  final String horario;
  final String titulo;
  final String subtitulo;
  final MeuguiaKind kind;
  final List<int> dias;
  final String? prescrito_por;
  final String origem;

  const MeuguiaItemModel({
    required this.id,
    required this.horario,
    required this.titulo,
    required this.subtitulo,
    required this.kind,
    required this.origem,
    this.dias = const [],
    this.prescrito_por,
  });

  factory MeuguiaItemModel.fromMap(Map<String, dynamic> map) {
    // TODO: implementar desserialização do backend
    throw UnimplementedError();
  }

  Map<String, dynamic> toMap() {
    // TODO: implementar serialização para o backend
    throw UnimplementedError();
  }
}

const Map<MeuguiaTipo, MeuguiaKind> tipo_to_kind = {
  MeuguiaTipo.atividade: MeuguiaKind.activity,
  MeuguiaTipo.medida: MeuguiaKind.measure,
  MeuguiaTipo.habito: MeuguiaKind.habito,
};
