/// Natureza do item do guia (usada para o ícone).
enum MeuguiaKind { med, activity, measure, habito }

/// Tipo escolhido pelo usuário ao adicionar um item ao guia.
enum MeuguiaTipo { atividade, medida, habito }

/// Item da rotina/medicação exibido em "Meu Guia".
class MeuguiaItemModel {
  final String id;
  final String horario;
  final String titulo;
  final String subtitulo;
  final MeuguiaKind kind;
  final List<int> dias;
  final String? prescrito_por;
  final String source;

  const MeuguiaItemModel({
    required this.id,
    required this.horario,
    required this.titulo,
    required this.subtitulo,
    required this.kind,
    this.dias = const [],
    this.prescrito_por,
    required this.source,
  });

  factory MeuguiaItemModel.fromMap(Map<String, dynamic> map) {
    return MeuguiaItemModel(
      id: map['id'] ?? '',
      horario: map['horario'] ?? map['time'] ?? '',
      titulo: map['titulo'] ?? map['title'] ?? '',
      subtitulo: map['subtitulo'] ?? map['sub'] ?? '',
      kind: MeuguiaKind.values.byName(map['kind'] ?? 'habito'),
      dias: List<int>.from(map['dias'] ?? map['days'] ?? const []),
      prescrito_por: map['prescrito_por'] ?? map['prescribedBy'],
      source: map['source'] ?? 'user',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'horario': horario,
      'titulo': titulo,
      'subtitulo': subtitulo,
      'kind': kind.name,
      'dias': dias,
      'prescrito_por': prescrito_por,
      'source': source,
    };
  }
}

const Map<MeuguiaTipo, MeuguiaKind> tipo_to_kind = {
  MeuguiaTipo.atividade: MeuguiaKind.activity,
  MeuguiaTipo.medida: MeuguiaKind.measure,
  MeuguiaTipo.habito: MeuguiaKind.habito,
};
